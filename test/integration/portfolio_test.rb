require "test_helper"
require "tmpdir"

class PortfolioTest < ActionDispatch::IntegrationTest
  setup do
    @experience = Experience.create!(
      company: "Duniatex Group",
      role: "IT Staff",
      location: "Jawa Tengah",
      employment_type: "Full-time",
      starts_on: Date.new(2026, 12, 1),
      current: true,
      bullets: [ "Built SAP ABAP finance reporting program using REGUP, LFA1 and ACDOCA." ],
      position: 1
    )
    @project = Project.create!(
      title: "Alivia Residence Website",
      slug: "alivia-residence",
      summary: "Production real estate site running on Cloudflare Workers.",
      description: "Full lifecycle real estate site.",
      role: "Internship",
      year: 2026,
      kind: :web,
      tags: [ "React", "Vite" ],
      stack: [ "React", "Vite", "Cloudflare Workers" ],
      built: [ "Listings and mortgage calculator." ],
      live_url: "https://aliviaresidence.com",
      featured: true,
      position: 1
    )
    @skill_group = SkillGroup.create!(name: "SAP", items: [ "SAP ABAP", "Open SQL" ], position: 1)
    @education = Education.create!(
      school: "Institut Teknologi Sepuluh Nopember",
      degree: "Bachelor of Computer Science",
      slug: "its-surabaya",
      location: "Surabaya",
      starts_on: Date.new(2022, 7, 1),
      ends_on: Date.new(2026, 10, 1),
      note: "GPA 3.36 / 4.00",
      description: "Computer Science at ITS Surabaya.",
      highlights: [ "HMTC ITS Documentation Bureau" ],
      position: 1
    )
    @organization = Organization.create!(
      name: "HMTC ITS",
      role: "Deputy Head of Documentation Bureau",
      slug: "hmtc-its",
      location: "Surabaya",
      period_label: "Aug 2024 – Jan 2026",
      description: "Informatics student association at ITS.",
      bullets: [ "Documented events across two terms." ],
      position: 1
    )
  end
  
  test "GET / renders all sections, security headers, and hides raw phone number" do
    get root_path
    assert_response :success

    assert_select "h1", /Winston/
    assert_select ".portrait-carousel__slide", count: 2
    assert_select ".portrait-carousel__dot", count: 2
    assert_select "#scroll-progress"
    assert_select ".lightbox"
    assert_select ".site-nav__indicator"
    assert_select ".nav-roll", minimum: 6
    assert_select ".resume-cta"
    assert_select ".cmd-trigger"
    assert_select ".cmd-backdrop"
    assert_select ".status-tooltip"
    assert_select "#about"
    assert_select "#experience", /Duniatex Group/
    assert_select "#work", /Alivia Residence Website/
    assert_select "#work .heatmap__cell", minimum: 70
    assert_select "#work .heatmap__swatch", count: 5
    assert_select ".page-curtain"
    assert_select "section#contact.contact--reveal"
    assert_select "#work .work-preview", count: 0
    assert_select "#skills", /SAP ABAP/
    assert_select "#skills .vreel__icon", minimum: 20
    assert_select "#education", /Institut Teknologi Sepuluh Nopember/
    assert_select "#education .edu-row__logo img"
    assert_select "#organisations", /HMTC ITS/
    assert_select "#organisations .org-card__logo img"
    assert_select "#off-the-clock"
    assert_select "#contact"
    assert_select "#contact button.contact__action", /Book a call/
    assert_select ".cal-backdrop"

    # Raw phone number must never appear as visible text; only wa.me link is exposed.
    assert_no_match(/087784522977/, response.body)
    assert_select "a[href=?]", "https://wa.me/6287784522977"

    # Security headers & CSP
    csp = response.headers["Content-Security-Policy"]
    assert_includes csp, "default-src 'self'"
    assert_includes csp, "frame-src 'self' https://cal.com https://app.cal.com"
    assert_includes csp, "object-src 'none'"
    assert_includes csp, "frame-ancestors 'none'"
    assert_equal "DENY", response.headers["X-Frame-Options"]
  end

  test "GET / renders cleanly when winston.jpg is missing and frames folder is empty" do
    Dir.mktmpdir do |empty_dir|
      FileUtils.mkdir_p(File.join(empty_dir, "frames"))
      original_root = AssetPresenceHelper.images_root
      begin
        AssetPresenceHelper.images_root = Pathname.new(empty_dir)
        get root_path
        assert_response :success
        assert_select ".hero__portrait .todo-box", /TODO: add photo/
        assert_select "#off-the-clock .todo-box", /TODO: add photos/
      ensure
        AssetPresenceHelper.images_root = original_root
      end
    end
  end

  test "GET /projects/:slug renders project detail with screenshot or placeholder block" do
    get project_path(@project)
    assert_response :success

    assert_select "h1", "Alivia Residence Website"
    assert_select "a[href=?]", "https://aliviaresidence.com"
    assert_select ".shot img"

    Dir.mktmpdir do |empty_dir|
      original_root = AssetPresenceHelper.images_root
      begin
        AssetPresenceHelper.images_root = Pathname.new(empty_dir)
        get project_path(@project)
        assert_response :success
        assert_select ".shot .todo-box", /projects\/alivia-residence\.jpg/
      ensure
        AssetPresenceHelper.images_root = original_root
      end
    end
  end

  test "GET /projects/:slug returns 404 for unknown slug" do
    get project_path(slug: "does-not-exist")
    assert_response :not_found
  end

  test "GET /educations/:slug renders carousel when photos exist, hides it when empty, and 404s unknown slug" do
    get education_path(@education)
    assert_response :success
    assert_select "h1", "Institut Teknologi Sepuluh Nopember"
    assert_select ".edu-head__logo img"
    assert_select ".carousel__media img", minimum: 7
    assert_no_match(/Placeholder reel/i, response.body)

    sma = Education.create!(
      school: "SMA Kolese Loyola",
      degree: "Senior High School, Science",
      slug: "sma-kolese-loyola",
      position: 2
    )
    get education_path(sma)
    assert_response :success
    assert_select ".edu-head__logo img"
    assert_select ".carousel__media img", minimum: 1
    assert_no_match(/Placeholder reel/i, response.body)

    Dir.mktmpdir do |empty_dir|
      original_root = AssetPresenceHelper.images_root
      begin
        AssetPresenceHelper.images_root = Pathname.new(empty_dir)
        get education_path(sma)
        assert_response :success
        assert_select ".carousel", count: 0
        assert_no_match(/Placeholder reel/i, response.body)
      ensure
        AssetPresenceHelper.images_root = original_root
      end
    end

    get education_path(slug: "unknown-school")
    assert_response :not_found
  end

  test "GET /organizations/:slug renders organisation detail with color logo and carousel, and 404s unknown slug" do
    get organization_path(@organization)
    assert_response :success
    assert_select "h1", "HMTC ITS"
    assert_select ".edu-head__logo img"
    assert_select ".carousel__media img", minimum: 9

    get organization_path(slug: "unknown-org")
    assert_response :not_found
  end

  test "GET /educations/short-courses renders all 8 certificates and credential links" do
    short_courses = Education.create!(
      school: "Short courses",
      degree: "Completed in 2026",
      slug: "short-courses",
      note: "8 verified credentials",
      highlights: [
        { "title" => "Introduction to Graphic Design; Basics of UI/UX", "issuer" => "Simplilearn SkillUP", "url" => "https://simpli-web.app.link/e/ybVQMY6BK8b", "image" => "certs1.png" },
        { "title" => "JavaScript Essentials 1", "issuer" => "Cisco Networking Academy & JS Institute", "url" => "https://www.credly.com/badges/d32d7066-2319-45a9-9557-0f010849c88c/public_url", "image" => "certs2.png" }
      ],
      position: 3
    )

    get education_path(short_courses)
    assert_response :success
    assert_select ".carousel__media img", minimum: 8
    assert_select "a[href=?]", "https://simpli-web.app.link/e/ybVQMY6BK8b"
    assert_select "a[href=?]", "https://www.credly.com/badges/d32d7066-2319-45a9-9557-0f010849c88c/public_url"
  end

  test "GET /resume sends resume.pdf as a PDF attachment" do
    get resume_path
    assert_response :success
    assert_equal "application/pdf", response.media_type
    assert_match(/attachment; filename="Winston-Juliand-Sitranata-Resume\.pdf"/, response.headers["Content-Disposition"])
  end

  test "GET /sitemap.xml renders valid XML with root and project URLs" do
    get sitemap_path
    assert_response :success
    assert_equal "application/xml", response.media_type
    assert_includes response.body, "<loc>http://www.example.com/</loc>"
    assert_includes response.body, "<loc>http://www.example.com/projects/alivia-residence</loc>"
    assert_includes response.body, "<loc>http://www.example.com/educations/its-surabaya</loc>"
    assert_includes response.body, "<loc>http://www.example.com/organizations/hmtc-its</loc>"
  end

  test "custom 404 and 500 error routes render in the site design" do
    get "/404"
    assert_response :not_found
    assert_select "h1", /does not exist/i

    get "/500"
    assert_response :internal_server_error
    assert_select "h1", /Something went wrong/i
  end
end
