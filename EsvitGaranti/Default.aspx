<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="EsvitGaranti.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Garanti Belgesi</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .garanti-container {
            max-width: 800px;
            margin: auto;
            padding: 20px;
            background-color: #fefefe;
            border: 1px solid #ddd;
            border-radius: 10px;
            margin-top: 40px;
            margin-bottom: 40px;
        }

        .firma-logo {
            max-width: 200px;
            height: auto;
            margin-bottom: 20px;
        }

        .text-justify {
            text-align: justify;
        }

        .lang-btn {
            justify-content: center;
            display: flex;
        }

            .lang-btn img {
                width: 64px;
                height: 72px;
                margin: 0 5px;
                cursor: pointer;
            }

        #arContent {
            direction: rtl;
            text-align: right;
            font-family: 'Arial', sans-serif;
            line-height: 1.8;
            margin: 30px;
            font-size: 16px;
        }

            #arContent h5 {
                text-align: center;
                font-size: 22px;
                font-weight: bold;
                margin-bottom: 30px;
            }

            #arContent p {
                margin-bottom: 15px;
            }

            #arContent ul {
                padding-right: 20px;
                margin-bottom: 30px;
            }

                #arContent ul li {
                    margin-bottom: 10px;
                }

            #arContent hr {
                margin-top: 40px;
                margin-bottom: 20px;
            }

            #arContent .contact-info {
                text-align: center;
                font-weight: bold;
            }
    </style>

    <script>
        function showSection(section) {
            document.getElementById('garantiDiv').style.display = (section === 'garanti') ? 'block' : 'none';
            document.getElementById('videoDiv').style.display = (section === 'video') ? 'block' : 'none';
        }
        function switchLang(lang) {
            // Header gizle/göster
            document.getElementById('trHeader').style.display = lang === 'tr' ? 'block' : 'none';
            document.getElementById('enHeader').style.display = lang === 'en' ? 'block' : 'none';
            document.getElementById('ruHeader').style.display = lang === 'ru' ? 'block' : 'none';
            document.getElementById('arHeader').style.display = lang === 'ar' ? 'block' : 'none';

            // Content gizle/göster
            document.getElementById('trContent').style.display = lang === 'tr' ? 'block' : 'none';
            document.getElementById('enContent').style.display = lang === 'en' ? 'block' : 'none';
            document.getElementById('ruContent').style.display = lang === 'ru' ? 'block' : 'none';
            document.getElementById('arContent').style.display = lang === 'ar' ? 'block' : 'none';
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container garanti-container shadow">
            <div class="text-center">
                <img src="images/logo.png" alt="Firma Logosu" class="firma-logo" />
                <img src="images/lapino.png" alt="Firma Logosu" class="firma-logo" />
                <div class="mb-4">
                    <button type="button" class="btn btn-primary me-2" onclick="showSection('garanti')">Garanti</button>
                    <button type="button" class="btn btn-info" onclick="showSection('video')">🎬 Tanıtım Filmi</button>
                </div>
            </div>

            <!-- Garanti İçeriği -->
            <div id="garantiDiv">
                <!-- Türkçe Başlık -->
                <div id="trHeader" class="text-center">
                    <h2 class="mt-3">GARANTİ ŞARTLARI</h2>
                    <p class="fw-bold">GARANTİ BELGE NO: 26-40 &nbsp;|&nbsp; BELGENİN İZİN TARİHİ: 08/11/2002</p>
                </div>

                <!-- İngilizce Başlık -->
                <div id="enHeader" class="text-center" style="display: none;">
                    <h2 class="mt-3">WARRANTY TERMS</h2>
                    <p class="fw-bold">WARRANTY DOCUMENT NO: 26-40 &nbsp;|&nbsp; DATE OF ISSUE: 08.11.2002</p>
                </div>

                <!-- Rusça Başlık -->
                <div id="ruHeader" class="text-center" style="display: none;">
                    <h2 class="mt-3">УСЛОВИЯ ГАРАНТИИ</h2>
                    <p class="fw-bold">ГАРАНТИЙНЫЙ ДОКУМЕНТ №: 26-40 &nbsp;|&nbsp; ДАТА АВТОРИЗАЦИИ ДОКУМЕНТА: 08/11/2002</p>
                </div>

                <!-- Arapça Başlık -->
                <div id="arHeader" class="text-center" style="display: none;">
                    <h2 class="mt-3">شروط الضمان</h2>

                    <p class="fw-bold">تاريخ المصادقة على الوثيقة 08.11.2022 &nbsp;|&nbsp; رقم وثيقة الضمان : 40-26</p>
                </div>
                <!-- Dil Seçim Butonları -->
                <div class="lang-btn my-2">
                    <img src="images/tr.png" alt="Türkçe" onclick="switchLang('tr')" title="Türkçe" />
                    <img src="images/us.png" alt="English" onclick="switchLang('en')" title="English" />
                    <img src="images/ru.png" alt="Русский" onclick="switchLang('ru')" title="Русский" />
                    <img src="images/ar.png" alt="اختصار" onclick="switchLang('ar')" title="اختصار" />
                </div>

                <!-- Türkçe İçerik -->
                <div id="trContent" class="text-justify">
                    <p>1. Garanti süresi son alıcının fatura tarihinden itibaren başlar ve 5 yıl garanti süresi uygulanır.</p>
                    <p>2. Ürün beraberinde verilen yardımcı malzemeler için garanti süresi 1 yıldır.</p>
                    <p>3. Garanti kapsamında ürünün tamir / değiştirme süresi 1 aydır ve ücret talep edilmez.</p>
                    <p>4. Garantimiz ile ilgili sorun çıkması halinde, Sanayi ve Ticaret Başkanlığı’na başvurulabilir.</p>
                    <p>5. Garanti Kapsamında olmayan durumlar aşağıdaki kılavuzda belirtilmiştir:</p>
                    <ul>
                        <li>Yanlış kullanım, kötü kullanım veya uygunsuz bakımdan kaynaklı hasarlar</li>
                        <li>Uygun şekilde yapılmayan montajlar</li>
                        <li>Su tesisatından gelen yabancı maddeler ve tortulardan kaynaklı hasarlar</li>
                    </ul>

                    <h5 class="mt-4">TANITMA VE KULLANMA KILAVUZU</h5>
                    <ul>
                        <li>Ürünler, taşıma ve depolama aşamasında darbe, kırık ve çizilmeye karşı korunmalıdır.</li>
                        <li>Montaj, satıcının bildireceği tesisatçılar tarafından yapılmalıdır.</li>
                        <li>Ürün içine su dolarak don etkisi ile çatlamaması için kapalı alanda muhafaza edilmelidir.</li>
                        <li>Lavabo ayakları taşıyıcı değildir. Lavabo ile ayak arasına 1-2 mm boşluk bırakılmalıdır.</li>
                        <li>Montajda çimento, alçı vb. donarken genleşen malzemeler kullanılmamalıdır.</li>
                        <li>Klozetin montajında kokuyu önlemek için contalı kada kullanılmalıdır.</li>
                        <li>Klozet ve hela taşlarına tuvalet kağıdı dışında tıkayıcı maddeler atılmamalıdır.</li>
                    </ul>

                    <hr />
                    <p class="mt-4">
                        Organize Sanayi Bölgesi 9. Cadde, ESKİŞEHİR<br />
                        Tel: 0(222) 236 16 76 &nbsp;&nbsp;|&nbsp;&nbsp; Fax: 0(222) 236 16 81
                    </p>
                </div>

                <!-- İngilizce İçerik -->
                <div id="enContent" class="text-justify" style="display: none;">
                    <p>1. The warranty period begins on the invoice date of the end-user and is valid for 5 years.</p>
                    <p>2. The warranty period for any accompanying accessories is 1 year.</p>
                    <p>3. The repair/replacement period under warranty is 1 month, and no service fee will be charged.</p>
                    <p>4. In the event of any issues related to the warranty, applications can be made to the Ministry of Industry and Trade.</p>
                    <p>5. Cases not covered by the warranty are listed below:</p>
                    <ul>
                        <li>Damages caused by incorrect, improper use or insufficient maintenance</li>
                        <li>Installation not carried out properly</li>
                        <li>Damages caused by foreign substances or sediment from the water installation</li>
                    </ul>
                    <h5 class="mt-4">USER MANUAL</h5>
                    <ul>
                        <li>Products must be protected against impacts, breakage, and scratches during transportation and storage.</li>
                        <li>Installation must be carried out by technicians recommended by the seller.</li>
                        <li>Products should be stored indoors to avoid cracking caused by water freezing inside the product.</li>
                        <li>Pedestals are not load-bearing. A gap of 1-2 mm should be left between the basin and the pedestal.</li>
                        <li>Do not use expanding materials such as cement or plaster during installation.</li>
                        <li>For toilet installation, please use a gasketed trap to prevent odors.</li>
                        <li>Do not dispose of clogging materials (other than toilet paper) into the toilet or squatting pans.</li>
                    </ul>

                    <hr />
                    <p class="mt-4">
                        Organize Sanayi Bölgesi 9. Cadde, ESKİŞEHİR<br />
                        Tel: 0(222) 236 16 76 &nbsp;&nbsp;|&nbsp;&nbsp; Fax: 0(222) 236 16 81
                    </p>
                </div>

                <!-- Rusça İçerik -->
                <div id="ruContent" class="text-justify" style="display: none;">
                    <p>1. Гарантийный срок начинается с даты выставления счета конечному покупателю, гарантийный срок составляет 5 лет.</p>
                    <p>2. Гарантийный срок на комплектующие, поставляемые вместе с изделием, составляет 1 год.</p>
                    <p>3. Гарантийный срок ремонта/замены изделия составляет 1 месяц, плата за ремонт не взимается.</p>
                    <p>4. В случае возникновения проблем можно обратиться в Главное управление по защите потребителей.</p>
                    <p>5. Ситуации, на которые не распространяется гарантия:</p>
                    <ul>
                        <li>Повреждения, вызванные неправильным использованием или ненадлежащим обслуживанием</li>
                        <li>Неправильная установка</li>
                        <li>Повреждения, вызванные отложениями из водопровода</li>
                    </ul>
                    <h5 class="mt-4">ВВЕДЕНИЕ И РУКОВОДСТВО ПО ИСПОЛЬЗОВАНИЮ</h5>
                    <ul>
                        <li>Изделия должны быть защищены от ударов и царапин при транспортировке и хранении.</li>
                        <li>Установку должны выполнять специалисты, о которых уведомит продавец.</li>
                        <li>Храните изделия в помещении, чтобы избежать замерзания воды внутри.</li>
                        <li>Пъедестал не несущие. Оставьте зазор 1-2 мм между умывальником и ножкой.</li>
                        <li>Не используйте материалы, расширяющиеся при установке (цемент, гипс).</li>
                        <li>Используйте гофру с прокладками для предотвращения запаха.</li>
                        <li>Не выбрасывайте в унитаз ничего, кроме туалетной бумаги.</li>
                    </ul>

                    <hr />
                    <p class="mt-4">
                        Organize Sanayi Bölgesi 9. Cadde, ESKİŞEHİR<br />
                        Tel: 0(222) 236 16 76 &nbsp;&nbsp;|&nbsp;&nbsp; Fax: 0(222) 236 16 81
                    </p>
                </div>

                <!-- Arapça İçerik -->
                <div id="arContent" class="text-justify" style="display: none;">
                    <h5>شروط الضمان</h5>

                    <p><strong>رقم وثيقة الضمان: 26-40 | تاريخ المصادقة على الوثيقة: 08.11.2022</strong></p>

                    <p>1- مدة الضمان هي 5 سنوات تبدأ فترة الضمان من تاريخ الفاتورة</p>
                   <p>2- مدة ضمان المنتجات المرفقة مع منتجات السيراميك هي سنة واحدة</p>
                    <p>3- مدة إصلاح أو استبدال المنتج تحت الضمان هي شهر واحد ولا يتم طلب أي رسوم خلال هذه الفترة</p>
                    <p>4- في حالة وجود أي مشاكل تتعلق بضمان المنتجات، يمكنك التقدم بطلب إلى غرفة الصناعة والتجارة</p>

                    <p><strong>لا يعتبر المنتج ضمن فترة الضمان في الحالات التالية:</strong></p>
                    <ul>
                        <li>الأضرار الناتجة عن التركيب والتأسيس الخاطئ للمنتج</li>
                        <li>الأضرار الناتجة عن الرواسب، والمواد الضارة القادمة من السباكة وشبكة الصرف</li>
                    </ul>

                    <h5 class="mt-4">دليل المستخدم</h5>
                    <ul>
                        <li>يجب حماية المنتجات من الصدمات والكسر والخدوش أثناء الشحن والتخزين</li>
                        <li>يجب تركيب المنتج بواسطة فنيين متخصصين ذوي الخبرة</li>
                        <li>يجب تخزين المنتج في مكان مغلق ومحمي من الماء، لأن ذلك سيسبب تشقق المنتج إذا تجمد هذا الماء داخله</li>
                        <li>عمود المغسلة لا يعتبر عنصر حامل، يجب ترك فراغ بمقدار 1-2 ملم بين الحوض والعمود</li>
                        <li>لا يجب استخدام الأسمنت والجبس أو المواد التي تتمدد عند التجمد وما إلى ذلك أثناء التثبيت</li>
                        <li>أثناء تركيب الصرف يجب استخدام أنبوب تصريف محكم الغلق لمنع ظهور الروائح</li>
                        <li>منعاً لتسرب التواليت، لا يجوز إلقاء أي مواد غير مهيئة للتصريف في حوض المرحاض</li>
                    </ul>

                    <hr />

                    <p class="contact-info">
                        منطقة الصناعة المنظمة، الشارع التاسع، إسكي شهير<br />
                        <span>الهاتف: <a href="tel:+902222361676">0(222) 236 16 76</a></span>
                        &nbsp;&nbsp;|&nbsp;&nbsp;
    <span>الفاكس: <a href="tel:+902222361681">0(222) 236 16 81</a></span>
                    </p>

                </div>
            </div>

            <!-- Tanıtım Videosu -->
            <div id="videoDiv" style="display: none;" class="text-center">
                <h4 class="mb-4">Tanıtım Videomuz</h4>
                <video controls width="100%" height="auto">
                    <source src="images/tanitim.mp4" type="video/mp4" />
                    Tarayıcınız video etiketini desteklemiyor.
                </video>
            </div>
        </div>
    </form>
</body>
</html>
