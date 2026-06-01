<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    version="1.0">

    <xsl:output method="text" encoding="UTF-8"/>

    <xsl:template match="sum-of-sequence">
        <xsl:call-template name="sum">
            <xsl:with-param name="from" select="number(from)"/>
            <xsl:with-param name="to" select="number(to)"/>
            <xsl:with-param name="acc" select="0"/>
        </xsl:call-template>
    </xsl:template>

    <xsl:template name="sum">
        <xsl:param name="from"/>
        <xsl:param name="to"/>
        <xsl:param name="acc"/>

        <xsl:choose>
            <xsl:when test="$from > $to">
                <xsl:value-of select="$acc"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:call-template name="sum">
                    <xsl:with-param name="from" select="$from + 1"/>
                    <xsl:with-param name="to" select="$to"/>
                    <xsl:with-param name="acc" select="$acc + $from"/>
                </xsl:call-template>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

</xsl:stylesheet>