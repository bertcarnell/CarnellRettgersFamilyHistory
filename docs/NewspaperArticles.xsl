<?xml version="1.0" encoding="UTF-8"?>
<!-- Copyright 2018 Robert Carnell -->
<!--
  Builds the complete static page docs/NewspaperArticles.html from
  docs/NewspaperArticles.xml.  Browsers no longer reliably support client-side
  XSLT, so this transform is run at build time with Saxon (see
  src/build_newspaper_pages.sh and .github/workflows/build-newspaper-pages.yml).
  Do not edit NewspaperArticles.html by hand; edit this file or the XML instead.
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="3.0">
    <xsl:output method="html" html-version="5" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html>
            <xsl:comment> Copyright 2018 Robert Carnell </xsl:comment>
            <xsl:comment> Generated from NewspaperArticles.xml by NewspaperArticles.xsl.  Do not edit by hand. </xsl:comment>
            <head>
                <meta charset="utf-8"/>
                <meta name="description" content="Carnell-Rettgers Genealogy"/>
                <meta name="viewport" content="width=device-width, initial-scale=1"/>
                <meta name="robots" content="noindex"/> <!-- Prevent page from being indexed -->
                <meta name="copyright" content="2018 Robert Carnell"/>

                <!-- Bicentennial Logo:  https://en.wikipedia.org/wiki/United_States_Bicentennial -->
                <link rel="stylesheet" type="text/css" href="stylesheets/CarnellRettgersFamily.css"/>
                <link rel="shortcut icon" type="image/png" href="favicon.png"/>

                <!-- Latest compiled and minified CSS -->
                <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css" integrity="sha384-BVYiiSIFeK1dGmJRAkycuHAHRg32OmUcww7on3RYdg4Va+PmSTsz/K68vbdEjh4u" crossorigin="anonymous"/>
                <!-- Optional theme -->
                <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap-theme.min.css" integrity="sha384-rHyoN1iRsVXV4nD0JutlnGaslCJuC7uwjduW9SVrLvRYooPp2bWYgmgJQIXwl/Sp" crossorigin="anonymous"/>
                <!-- jQuery (necessary for Bootstrap's JavaScript plugins) -->
                <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
                <!-- Latest compiled and minified JavaScript -->
                <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js" integrity="sha384-Tc5IQib027qvyjSMfHjOMaLkfuWVxZxUPnCJA7l2mCWNIpG9mGCD8wGNIcPD7Txa" crossorigin="anonymous"></script>

                <!-- all paragraphs in indented similarly -->
                <style>
                    p {text-indent: 10pt;}
                </style>
                <title>Newspaper Articles</title>
            </head>

            <body>
                <div id="includeHeader"></div><script>$("#includeHeader").load("navbar1.html");</script>

                <div class="container-fluid" style="padding:0">
                    <img class="img-responsive" src="images/ReadingEagle19760329.PNG" alt="ReadingEagle" style="width:100%"/>
                </div>

                <div class="jumbotron-fluid" style="padding-left:15px">
                    <h1>Carnell-Rettgers Family History</h1>
                    <h3>Newspaper Articles</h3>
                </div>

                <div class="container-fluid">
                    <h4>Notes</h4>
                    <ul>
                        <li>Links to the <a href="https://news.google.com/newspapers" target="_blank" rel="noopener noreferrer">Google Newspaper Archive</a> sometimes take you to the wrong article. Please search the page near the highlighted article to find the correct one.  Not every article on a Google newspaper page can be linked.</li>
                        <li>The articles on this web page are for my personal genealogical research.  Please follow all applicable copyright laws in your use of these articles.
                            <ul>
                                <li><a href="https://www.legalgenealogist.com/2012/09/12/copyright-and-the-obit/" target="_blank" rel="noopener noreferrer">Copyright and the obit</a></li>
                                <li><a href="https://www.legalgenealogist.com/2012/09/13/copyright-and-the-post-1963-obit/" target="_blank" rel="noopener noreferrer">Copyright and the Post 1963 obit</a></li>
                                <li><a href="http://blog.frontrunnerpro.com/obituary-pirates-what-you-should-know-about-your-obituaries-and-online-revenues/" target="_blank" rel="noopener noreferrer">Obituary Pirates</a></li>
                                <li><a href="https://www.archives.com/experts/macentee-thomas/copyright-and-genealogy.html" target="_blank" rel="noopener noreferrer">Copyright and Genealogy</a></li>
                                <li><a href="https://www.nolo.com/legal-encyclopedia/fair-use-rule-copyright-material-30100.html" target="_blank" rel="noopener noreferrer">Fair Use</a></li>
                            </ul>
                        </li>
                    </ul>
                    <hr/>
                    <h4>Search</h4>
                    <p>In order to search this page...</p>
                    <ul>
                        <li>On a desktop browser:  Use <code>[CTRL]-F</code> to open a text search on the page.</li>
                        <li>Android Chrome browser:  Press the three vertical dots in the upper right, use <code>Find on page</code></li>
                    </ul>
                </div>
                <hr/>
                <div id="article_zone">
                    <xsl:call-template name="articles"/>
                </div>
                <div id="includeFooter"></div><script>$("#includeFooter").load("footer.html");</script>
            </body>
        </html>
    </xsl:template>

    <!-- The article list (formerly the whole of this stylesheet, applied in the browser) -->
    <xsl:template name="articles">
        <xsl:for-each select="dataroot/SortedNewspaperLinks">
            <xsl:sort select="LastName"/>
            <xsl:sort select="FirstName"/>
            <xsl:sort select="MaidenName"/>
            <h3>
                <xsl:if test="MaidenName">
                    <xsl:value-of select="concat(LastName, ', ', FirstName, ' ', MaidenName)"/>
                </xsl:if>
                <xsl:if test="not(MaidenName)">
                    <xsl:value-of select="concat(LastName, ', ', FirstName)"/>
                </xsl:if>
            </h3>

            <ul>
                <xsl:variable name="varNewspaperName" select="substring(concat('N/A', NewspaperName), (3+1) * number(boolean(NewspaperName)))"/>
                <xsl:variable name="varNewspaperPage" select="substring(concat('N/A', Page), (3+1) * number(boolean(Page)))"/>
                <xsl:variable name="varNewspaperColumn" select="substring(concat('N/A', Column), (3+1) * number(boolean(Column)))"/>
                <xsl:variable name="varNewspaperDate" select="substring(concat('N/A', NewspaperDate), (3+1) * number(boolean(NewspaperDate)))"/>
                <xsl:variable name="varNewspaperDay" select="substring(concat('N/A', NewspaperDay), (3+1) * number(boolean(NewspaperDay)))"/>
                <li><xsl:value-of select="concat($varNewspaperName, ', ', $varNewspaperDay, ', ', $varNewspaperDate, ', pg: ', $varNewspaperPage, ', column: ', $varNewspaperColumn)"/></li>
                <xsl:if test="Link">
                    <li>
                        <xsl:element name="a"> <!-- <a href="http://Link" target="_blank">Link</a> -->
                            <xsl:attribute name="href">
                                <xsl:value-of select="Link"/>
                            </xsl:attribute>
                            <xsl:attribute name="target"> <!-- target="_blank" will open a new tab when the link is clicked -->
                                <xsl:text>_blank</xsl:text>
                            </xsl:attribute>
                            <xsl:text>Link</xsl:text>
                        </xsl:element>
                    </li>
                </xsl:if>
            </ul>
            <div class="newspaper">
                <xsl:value-of disable-output-escaping="yes" select="Transcription"/>
            </div>
            <xsl:if test="Translation">
                <div class="newspaper">
                    <xsl:value-of disable-output-escaping="yes" select="Translation"/>
                </div>
            </xsl:if>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
