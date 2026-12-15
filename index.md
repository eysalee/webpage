---
layout: default
title: About
permalink: /index.html
---

<div class="container mt-3 d-block d-sm-none">
    <div class="row">
      <div class="col-5 d-block d-sm-none">
        <img id="mainPhoto1" src="" alt="Main website photo" width="100%" height="auto">
      </div>
    </div>
  </div>
  <div class="container mt-3">
    <div class="row">
      <div class="col-5 d-none d-sm-block">
        <img id="mainPhoto2" src="" alt="Main website photo" width="100%" height="auto">
      </div>
      <div id="About Me" class="col-6">
      	<h2>Eysa Lee</h2>
      	Email: {{ site.data.eysa.email }}
      	<br>
        <div>
          <a href="resources/CV.pdf">CV</a>
-
          <a href="https://dblp.org/pid/202/3137">dblp</a>
-
          <a href="https://scholar.google.com/citations?user=NIgkvEUAAAAJ">GScholar</a>
        </div>
        <br>
        I am an Assistant Professor of <a href="https://cs.barnard.edu/">Computer Science</a> at <a href="https://barnard.edu/">Barnard College</a>, an Affiliate Faculty in the <a href="https://www.cs.columbia.edu/">Department of Computer Science</a> at <a href="https://www.columbia.edu/">Columbia University</a>, and a member of the <a href="https://datascience.columbia.edu/">Data Science Institute (DSI)</a> at Columbia University.
        <br>
        My research interests are in cryptography, specifically threshold signatures, multi-party computation, and digital credentials.
    </div>
    <div class="col-12">
        <br>
        I completed my PhD in 2023 at <a href="https://www.khoury.northeastern.edu/">Northeastern University</a> advised by <a href="https://shelat.khoury.northeastern.edu/">abhi shelat</a> and was a Postdoctoral Research Associate in the <a href="https://dsi.brown.edu/"> Data Science Institute (DSI)</a> at <a href="https://www.brown.edu/">Brown University</a> under the mentorship of <a href="https://cs.brown.edu/people/alysyans/">Anna Lysyanskaya</a>.
        <!-- <br> -->
        Before that, I completed my undergraduate studies at <a href="https://www.utexas.edu/">The University of Texas at Austin</a>.
        <br>
      <br>
        I generally try to stay on top of emails, but somethings things get lost in my inbox (especially while traveling). If you don't hear back within a week, feel free to send a follow-up. I kindly request you refrain from overuse of generative AI in emails to me.
        <br>
        <br>
        <b>Interested in working with me?</b> Please see this <a href="workwithme.html">page</a> for more information. 
        <br>For those applying to the CS PhD program at Columbia for Fall 2027, <span style="color:#DC143C;">I unfortunately do not have funding to admit any PhD students</span>.
        <br><br>
        <h5>Quick Links to Current Courses ({{ site.data.courses.current.semester }}):</h5>
        <ul>
          {% for offering in site.data.courses.current.offerings %}
        <li><a href="{{ offering.url }}">{{ offering.course_number }}</a> ({{ offering.title }})</li>
        {% endfor %}
        </ul>
        {% if site.data.courses.upcoming.semester %}
        <h5>Quick Links to Upcoming Courses ({{ site.data.courses.upcoming.semester }}):</h5>
        <ul>
        {% for offering in site.data.courses.upcoming.offerings %}
        <li><a href="{{ offering.url }}">{{ offering.course_number }}</a> ({{ offering.title }})</li>
        {% endfor %}
      </ul>
        {% endif %}
        <b>Office Hours:</b> {{ site.data.eysa.office_hours }} ({{ site.data.eysa.office_location }}) or by appointment
        <br>
        <br>
        <b>How to pronounce my name:</b>
        My name is pronounced like Lisa without the "L" or Isa like <a href="https://www.nick.com/info-page/2azwci/isa-the-iguana">"Isa the Iguana" from Dora the Explorer</a> (unfortunately I do not know any cool facts about the rainforest... but I did once disappoint a small child by not being an iguana).
        <!-- <br>
        <br>
        <b>Misc:</b>
        In my spare time, I enjoy <a href="/doodles/">doodling</a>, as evident by the <a href="https://github.com/eysalee/alice-and-bobs">Alice and Bob characters</a> in my presentations. -->
        <br>
        <br>
        <br>
        <h4>Professional Updates:</h4>
        <table class="table professional-updates">
          <tbody>
            <tr>
            <td style="text-align:center; vertical-align: middle;"><b>Dec 2026</b></td>
            <td>Not so much a "professional" update, but I've finally moved <a href="/doodles">crypto_doodles to my website</a> :)
            </td>
          </tr>
          <tr>
            <td style="text-align:center; vertical-align: middle;"><b>Dec 2026</b></td>
            <td>Baby's <a href="https://www.theverge.com/ai-artificial-intelligence/1049852/encryption-ai-cracked-rumors">first quote in the news</a>!! Thank you SO much to Yael Grauer (and The Verge) for taking the time to speak to me about why cryptographer's cared so much about this and how generally underappreciated cryptanalysis is! 
            </td>
          </tr>
          <tr>
            <td style="text-align:center; vertical-align: middle;"><b>Nov 2026</b></td>
            <td>I'm on my first search committee! Barnard CS is looking to hire for an endowed (open rank) professor position focused on cancer research. Official job posting is up!
            </td>
          </tr>
          <tr>
            <td style="text-align:center; vertical-align: middle;"><b>June 2026</b></td>
            <td><a href="https://alexiskorb.me/">Alexis Korb</a> and I will be hosting a small <a href="https://sites.google.com/view/crypto26-teachingworkshop/">workshop on teaching-oriented academic jobs</a> during the free afternoon at CRYPTO this year! If you're interested in learning more about these types of positions (either for yourself or your students), feel free to show up! We're also very interested in getting in touch with cryptographers in teaching-heavy jobs (e.g., teaching faculty or those at liberal arts colleges) that we haven't already met.
            </td>
          </tr>
          <tr>
            <td style="text-align:center; vertical-align: middle;"><b>April 2026</b></td>
            <td>The <a href="https://www.dagstuhl.de/26171">Dagstuhl seminar</a> on Privacy-Preserving Authentication was absolutely amazing :) :) :) Can you find me in the photos? (Hint: some of the attendees are very tall...)
            </td>
          </tr>
          <tr>
            <td style="text-align:center; vertical-align: middle;"><b>April 2026</b></td>
            <td>Congratulations to <a href="https://madihaz.com/">Madiha Zahrah Choksi</a> on being awarded a DSI Postdoc Fellowship!! So excited to be one of her co-mentors when she joins in the fall!!!
            </td>
          </tr>
          <tr>
            <td style="text-align:center; vertical-align: middle;"><b>Mar 2026</b></td>
            <td>I can't believe it either, but I'm on the <a href="https://www.iacr.org/schools/propose.php">IACR Schools Committee</a>!! Very excited to evaluate proposals for cryptology schools :)
            </td>
          </tr>
          <tr>
            <td style="text-align:center; vertical-align: middle;"><b>Jan 2026</b></td>
            <td>I guess I'm on the steering committee for <a href="https://www.cfail.org/">CFAIL</a> now? Let's all continue to fail better ٩(^ᗜ^ )و
            </td>
          </tr>
          <tr>
            <td style="text-align:center; vertical-align: middle;"><b>Dec 2025</b></td>
            <td>Woah, I'm now a member of the <a href="https://datascience.columbia.edu/">DSI</a> at Columbia (affiliated with the <a href="https://datascience.columbia.edu/research/centers/cybersecurity/">Cybersecurity Center</a>)! 
            </td>
          </tr>
          <tr>
            <td style="text-align:center; vertical-align: middle;"><b>Aug 2025</b></td>
            <td>Woohoo! Our paper on signature functionalities was accepted to TCC 2025! Aarhus, here we come!
            </td>
          </tr>
          <tr>
            <td style="text-align:center; vertical-align: middle;"><b>May 2025</b></td>
            <td>Yay! Our paper on multi-holder anonymous credentials was accepted to CRYPTO 2025! See you all there!
            </td>
          </tr>
          <tr>
            <td style="text-align:center; vertical-align: middle;"><b>Spring 2025</b></td>
            <td>I'M GOING TO BE A PROFESSOR!!  I'm so so so excited to announce starting July 2025, I'll be an Assistant Professor of <a href="https://cs.barnard.edu/">Computer Science</a> at <a href="https://barnard.edu/">Barnard College</a>, <a href="https://www.columbia.edu/">Columbia University</a>!!
            </td>
          </tr>
          <tr>
            <td style="text-align:center; vertical-align: middle;"><b>Fall 2024</b></td>
            <td>I'm planning to go on the job market! Wish me luck :)
            </td>
          </tr>
          </tbody>
        </table>
        {% assign last_updated = page.last_updated %}
        <p id="homepage-last-updated" class="small text-muted"{% unless last_updated %} hidden data-revision="{{ site.github.build_revision | default: 'main' | escape }}"{% endunless %}>
          Last updated <time{% if last_updated %} datetime="{{ last_updated }}"{% endif %}>{% if last_updated %}{{ last_updated | date: '%B %-d, %Y' }}{% endif %}</time>
        </p>
        <br><br>
    </div>

{% unless last_updated %}
<script>
  (async () => {
    const label = document.getElementById('homepage-last-updated');
    const endpoint = new URL('https://api.github.com/repos/eysalee/webpage/commits');
    endpoint.search = new URLSearchParams({ sha: label.dataset.revision, path: 'index.md', per_page: '1' });

    try {
      const response = await fetch(endpoint, { credentials: 'omit', referrerPolicy: 'no-referrer' });
      if (!response.ok) return;

      const [latestCommit] = await response.json();
      const date = new Date(latestCommit?.commit?.committer?.date);
      if (Number.isNaN(date.getTime())) return;

      const time = label.querySelector('time');
      time.dateTime = date.toISOString();
      time.textContent = new Intl.DateTimeFormat('en-US', {
        dateStyle: 'long', timeZone: 'America/New_York'
      }).format(date);
      label.hidden = false;
    } catch {
      // Keep the label hidden when the commit date is unavailable.
    }
  })();
</script>
{% endunless %}

<script>
  now = new Date();
  if ((now.getSeconds() % 12) == 0){
    document.getElementById("mainPhoto1").src = "images/lechatblanc.jpeg";
    document.getElementById("mainPhoto2").src = "images/lechatblanc.jpeg";
  } else if ((now.getSeconds() % 12) == 1){
    document.getElementById("mainPhoto1").src = "images/concern.jpg";
    document.getElementById("mainPhoto2").src = "images/concern.jpg";
  } else if ((now.getSeconds() % 12) == 2){
    document.getElementById("mainPhoto1").src = "images/waterfall.JPG";
    document.getElementById("mainPhoto2").src = "images/waterfall.JPG";
  } else if ((now.getSeconds() % 12) == 3){
    document.getElementById("mainPhoto1").src = "images/clouds.JPG";
    document.getElementById("mainPhoto2").src = "images/clouds.JPG";
  } else if ((now.getSeconds() % 12) == 4){
    document.getElementById("mainPhoto1").src = "images/elevator.jpg";
    document.getElementById("mainPhoto2").src = "images/elevator.jpg";
  } 
  else if ((now.getSeconds() % 12) == 5){
    document.getElementById("mainPhoto1").src = "images/serious.PNG";
    document.getElementById("mainPhoto2").src = "images/serious.PNG";
  } else if ((now.getSeconds() % 12) == 6){
    document.getElementById("mainPhoto1").src = "images/bow.JPG";
    document.getElementById("mainPhoto2").src = "images/bow.JPG";
  } else {
    document.getElementById("mainPhoto1").src = "images/me.jpg";
    document.getElementById("mainPhoto2").src = "images/me.jpg";
  }
</script>
