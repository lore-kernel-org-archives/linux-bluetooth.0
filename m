Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886215;
	b=Ngfe+QZi5FC/Qo1B35nKrR9nI6uuMAmda19X0v39at8qfOAVwhhttfINVvqwzj61R+Df
	 ka/OLlqmBCar1Acnm220FXaUWpNXtzdvieff0PhMnNbaJcQFOzy7AUNmuUw6tZiitBr2Z
	 8HztLnMxjy2fjPoDx9oZS08ds2HxHj1R2rJbNu+tTeOekA9b1Ht8UtDc6XVl60DRNsW1c
	 BCwGO/Gxw0e5eJPUG8CvoviZWWkfSQ4MBm82JM2IYtX4He5eKKSsskM7V4zqS2kjIJeMs
	 t/PbFs7nN1wckcRgNAnFtfjywe1e2AR+xNuRtRlnj4n2ax8UTu6CCTRZX+dmgBehvnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886215;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/Hfw6xruKVcvBFECZMqtc/e4Xg2P1RfvkX7fkiX1n4A=;
	b=X/bjQI10xFA/IvR/FxQAbXEoStthWDrFDQDJcMt4bmTuUYgHW9kE5Q5na62RVVFOB232
	 gf9n+UFa3ory3OF/YByhcRCQVJFrld0rsxK8vnRuEP2Jc0/xMpGgImSXSI1f0AeRBRuX0
	 34O10tMLN2uRNSpyPWBEE28aZuzDxnWIf1FtAD1Yvt2v5aKJTeVO2EHGSHmBgBD3aBEX7
	 e22+ariSkztdj62Uetu60X9TPzCQK8eIzxtL0guyMvV+3yQ/uxvsrNctCC9UrAsSDkMZF
	 v3mm6zOoyvk70X5NQdNA0X72ACtmcD4HlWBVBgYfOelk8zKBsow44yQJ81JD48eG1vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=astier.eu;
	spf=pass smtp.mailfrom=astier.eu;
	dkim=pass header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=gwFA2C35;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dZy9v36v;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFDB606A683
	for <linux-bluetooth@vger.kernel.org>; Sat,  2 Jan 2027 10:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CFDB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=astier.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astier.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=gwFA2C35;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dZy9v36v
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id E3008EC02D4
	for <linux-bluetooth@vger.kernel.org>; Sat,  2 Jan 2027 05:36:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Sat, 02 Jan 2027 05:36:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798886213; x=
	1798972613; bh=/Hfw6xruKVcvBFECZMqtc/e4Xg2P1RfvkX7fkiX1n4A=; b=g
	wFA2C35ays1wD87WCwbt7PM2cVEqRfQl4h7vLEu1P01aWhBQiP0VydQhFdtyuJev
	vX/W67t1pYHIBu6Cm+FtivhQYIxDnsHwyLU9detUEpFM0oqFeM2TRzhU26QKbUjN
	QEtx71SX34yzMiJYkX277HESCEZwnACz0S/Bl/9f/Lr60YPJ98M7nlr4Izk6MnJK
	3Hubtt2CSd9wB7sScweWhbXeQ1COmmNx9TzA/UjdbiZL4w+JTOfTHjrTkqNtbDL9
	2V/YD5H2AnW+rLKANimPbGMCorayuz4HUpTjdEJ+9SzZhPSieNOH3GW78YY9HK7i
	xEXVcKeoDPDGu8Hp3bqKg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798886213; x=1798972613; bh=/
	Hfw6xruKVcvBFECZMqtc/e4Xg2P1RfvkX7fkiX1n4A=; b=dZy9v36vtt9SENLIZ
	TBHldyR2g73/k0asTdZOHHOlKRebRPiRyu0NwbGrOmdGJdH7jL/23ER7l1X38Jho
	sMQgpSOrSwRda+gEyV+/3FdeqtjClDUCHMJ+SpadsKwwSfWOu+6+V6dpRTJl3azR
	wh02pm30FLR425kq58lD+fwtzAPfq4zoCgeuLGgjarUhrv3X4DTEys7bAlUhL7ZE
	HoTfDQKEjGxkjsKAAYsFUoEnCHT/IZxLYAK89mcT6toxXv6zEuv0nfJv0fA/BPeU
	G5+BW7Kq8E3mvwrL1k4xTHCx4nXUdBlgHr5iRFoLw4GiByaW36c+KRsIKM5sv6/1
	FQ9Sg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798886213; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGxpbnV4LWJsdWV0b290aEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:f3wXWzswNQH64QjPOHe79vQYPBu8OGMloFL7Jiv+rWKIiCW
	9B8nJhvJA3a7Srlif4wuEey76mPNabepbDPBvu2aUgBttzKzPk6sjR97m4ntDorT
	Cl0JNFe3XsZAwU6Q+CcaVqind2co9Oe8MQ9KaNdUqN/ErRkoHG7NgcChj0xzaZJB
	IB1XZHGqVnQsbI8+fiwNWD7YM5DUQivox26YpVCiNEdOV+c/R+IAL5XnX9knOtHR
	z9FqtCUzHeEeh5KihI68GytQBD0oSlPcnKpq7ppTBm7Z7rYwN0Yn08v1qMiTNJ/l
	d5b52JCpzamSmYNufvImDl3tRQveMO6LQVT4ABQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2QSKjjZd+VrYFOjOpI64M5cIqLOCDfudsPaHbmjZelc=:fHxH4GrGME0nVbANTfpJKORm4ALxvZ2FH102Y5OsCIE=;
X-ME-Sender: <xms:RdM4a4afWoCZliWsC9-c8RqlBjcZq9YxY8CHotPOcq45coE-nEeTCA>
    <xme:RdM4awy5MOm6kyucqcrbzajlb5sDt8AnYiWS5YZELX2_O_QGXe_rQ6qXR57ZCPshn
    ivw1LOSzuM0izJ8DhSpl0TRpM9Q1B4No_T4gU-ryRKv1xgFywJCAbc>
X-ME-Received: <xmr:RdM4a8eigdEMKLDAMCtyIq1rFzDy0Pwc3g6F1NDmBybwZYP-qRBjykpDlv7p5wlJplXr7LkKTvw_eLvVnvZOUw>
X-ME-Proxy-Cause: dmFkZTF9u2lbhuo5CwsYlMtkjK9t5VsRRKDR0XrhhaO/COcsOCKNXcoqazzxSrXIj8xwDr
    wuoiic2C/mxHAsgEemspP2WevueFnMsaYOwXoH46w2xq7WdztsrnGONohscYIFJliRCuG3
    XBoDJtwoKrpzBYt7FGGduv6tNqOdUbOP+jF2eYkZ3+dk2NeikdigSxg7w/nAOR5w7/9XVq
    HrLWwWl22jghMx6gOIc3PUIzN9Ri4caXEk76jGXgt1EsnV7a9Db57K+YtqHLw+7XVCEcsz
    6egfbNU8aJ3H4ugO7Og86bTKVnJoZ5Y4x3Zt3gx7Iaz1Y5m4m3kWKrd4phcXQU9arqphUp
    LRq8Ebu1Vh/sSnewa9Be7sly6iw1kFL4E2Cq/5Hcyxp5x7nszzXgMEOWjtTBIUDP99gqA2
    vZAdm16lgZp+DdeeksSJ2mpV4VkMj3ZVFZ9NkAQhUqw1/+i6H7MjdRcrAav9oy2CSyQe4/
    sEHbmIfYAEoF5jilgYkb7kzy2zrjOqGgMXxYkp9weP3xgqdv9ig0VX4l9m5m6+UB0p0jdw
    QiXWm/bVMSEu8h7WhBomaJdHj3xh2uD4vi4F9eG+/Ta3ATOQqarFvqKQgCMoY8ZYyYLbsW
    GPSGH3/6gE7wEyiSzbgyorZWH8Zn+J/xTkO+AFBYKHTzpJVtRZL0poAA5QAw
X-ME-Proxy: <xmx:RdM4a97aX9eZ7N_ajxoAv5fVSYw-C5fjG2uCRMJc7QzQnzkT6vSn_g>
    <xmx:RdM4a5IqlH1d36UMo_y7AqUU8eZnS6OSV8-SwQKDXZzS_Q3_HOzXWg>
    <xmx:RdM4a9yPO2hBFDDyFphmrxi_mOZnuqyEWHMFamvvvFSb2zcvCSNZww>
    <xmx:RdM4a5K7UEL8ybABPQiyc2BKqPs11PixCrB6X2bZ-HKqautyg8jOCQ>
    <xmx:RdM4axZA1XhZaQ88D_GOP2TSteufddz0W8ZvOZTCxatXJ_Zq_ry46wNf>
Feedback-ID: iccec46d4:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 2 Jan 2027 05:36:52 -0500 (EST)
From: Anisse Astier <anisse@astier.eu>
To: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	Anisse Astier <anisse@astier.eu>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH v2 1/2] Bluetooth: hci_bcm4377: fix completion ordering issue
Date: Sat,  2 Jan 2027 11:36:42 +0100
Message-ID: <20270102103644.350119-2-anisse@astier.eu>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102103644.350119-1-anisse@astier.eu>
References: <20270102103644.350119-1-anisse@astier.eu>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Update fields before waking any potential thread that will read them,
and could (very unlikely) read a stale value.

This ordering issue was found through review of the surrounding code; I
did not trigger it in practice.

Looking a bit more at the history of the code, it evolved before
submission, and initially the cached values were only for the interrupt
handler, so ordering had no impact. Then they were also used elsewhere
in the code to prevent costly MMIO reads, and that introduced a
potential race.

Fixes: 8a06127602de ("Bluetooth: hci_bcm4377: Add new driver for BCM4377 PCIe boards")
Signed-off-by: Anisse Astier <anisse@astier.eu>
Reviewed-by: Sven Peter <sven@kernel.org>
---
Changes since v1:
 - picked up reviewed-by

 drivers/bluetooth/hci_bcm4377.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/bluetooth/hci_bcm4377.c b/drivers/bluetooth/hci_bcm4377.c
index ab5a593ec0ad..6a7d117cf23e 100644
--- a/drivers/bluetooth/hci_bcm4377.c
+++ b/drivers/bluetooth/hci_bcm4377.c
@@ -849,9 +849,9 @@ static irqreturn_t bcm4377_irq(int irq, void *data)
 			"bootstage = %d -> %d, rti state = %d -> %d\n",
 			bcm4377->bootstage, bootstage, bcm4377->rti_status,
 			rti_status);
-		complete(&bcm4377->event);
 		bcm4377->bootstage = bootstage;
 		bcm4377->rti_status = rti_status;
+		complete(&bcm4377->event);
 	}
 
 	if (rti_status > 2)
-- 
2.98.0

