<?xml version="1.0" encoding="UTF-8"?>
    <xsl:output method="text" encoding="UTF-8"/>
    <xsl:template match="/">

        <xsl:text>Комплекс Курская: всего занятий </xsl:text>
        <xsl:value-of select="count(//complex[@name='КУ']/lesson)"/>
        
        <xsl:text>Комплекс ВДНХ: всего занятий </xsl:text>
        <xsl:value-of select="count(//complex[@name='ВТ']/lesson)"/>
        
        <xsl:text>Занятий в 10:00: </xsl:text>
        <xsl:value-of select="count(//lesson[@time='10:00'])"/>
    
        <xsl:text>Занятий в 15:30: </xsl:text>
        <xsl:value-of select="count(//lesson[@time='15:30'])"/>
        
        <xsl:text>Занятий в 17:20: </xsl:text>
        <xsl:value-of select="count(//lesson[@time='17:20'])"/>
    
        <xsl:text>Первое занятие: </xsl:text>
        <xsl:value-of select="(//lesson)[1]/@name"/>
        <xsl:text> состоялось </xsl:text>
        <xsl:value-of select="(//lesson)[1]/@date"/>
        
        <xsl:text>Последнее занятие: </xsl:text>
        <xsl:value-of select="(//lesson)[last()]/@name"/>
        <xsl:text> состоялось </xsl:text>
        <xsl:value-of select="(//lesson)[last()]/@date"/>
        
        <xsl:text>Занятий по DTD: </xsl:text>
        <xsl:value-of select="count(//lesson[@subject='DTD'])"/>
        
        <xsl:text>Чётных занятий на Курской: </xsl:text>
        <xsl:value-of select="count(//complex[@name='КУ']/lesson[position() mod 2 = 0])"/>
        
        <xsl:text>Нечётных занятий на ВДНХ: </xsl:text>
        <xsl:value-of select="count(//complex[@name='ВТ']/lesson[position() mod 2 = 1])"/>
        
    </xsl:template>
