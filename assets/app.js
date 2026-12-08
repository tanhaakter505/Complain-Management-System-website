document.addEventListener('DOMContentLoaded',()=>{
  document.querySelectorAll('form[onsubmit]').forEach(form=>form.addEventListener('submit',e=>{if(!confirm('Are you sure you want to continue?'))e.preventDefault()}));
  document.querySelectorAll('button[type="submit"],button:not([type])').forEach(button=>button.addEventListener('click',()=>{if(button.form&&button.form.checkValidity()){button.dataset.originalText=button.textContent.trim();}}));
});
