// js/sidebar-toggle.js
document.addEventListener('DOMContentLoaded', function(){
  const btn = document.getElementById('mobileToggleBtn');
  const sidebar = document.querySelector('.sidebar');
  const content = document.querySelector('.content');

  if(!btn || !sidebar) return;

  btn.addEventListener('click', function(){
    sidebar.classList.toggle('open');               // mobile open/close
    // when sidebar open on mobile, keep content fullwidth or not.
    if(sidebar.classList.contains('open')) content.classList.remove('fullwidth');
    else content.classList.add('fullwidth');
  });

  // optional: close sidebar when clicking any link (mobile)
  document.querySelectorAll('.sidebar .nav-link').forEach(a=>{
    a.addEventListener('click', ()=> {
      if(window.innerWidth < 993) sidebar.classList.remove('open');
    });
  });
});
