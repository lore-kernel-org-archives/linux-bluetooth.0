Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713539;
	b=lDqhtNPCUudWYU1gUWYiDVBGNcTnD4159nP6wqxxZNPMkVqRbuuP+8DyvXSj/caCJg6c
	 wvMkPQsceodfvjs76dfRSvZbdIW5yiixXIwMoJ5aOK07qeMDH4siWEMYqiLM2IZBV1//R
	 r45r1QmnvKA+mq5TY8Zi9T7Oe5zmJhO8cNhcazQq6dpc8SRBAdeohEqWexZ1HsXewL9W6
	 p9v/sBD6T3D4F2ENzSZyuVp16bHF+PjJjyTrXVhFr115fQk/bzDq9eYe1cFQi39840Svs
	 bjjpaFKG1QDBDCtxHMP60zH182HAyBw8xPENukQ/Cly+Vumdn1baO/wWYm9uNjjSftg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LvLgCFAMV9pM32XYSqtdldMuiTBZn13GMPO9dT8Vr28=;
	b=jxwdlkmOOAS7oz0xJ4e2nfo3EiOUceVdt7tZ5IkpKTJT93NUtJuDE9EKyyrfhQjowhOA
	 +/vzn651AUyC40UfYrhwk82jjrAVjLUNOcW67Z9rL/J84fh28Lytpo9a50gBsROhp5kLP
	 uyqW+sKCNx9ozI/+P76nmecRmsC0aVSiWEHPP8k7FwUj4z5qKw7LAraWQSLSjidNZRE+E
	 oWp72pL03gvPbKMZ53uhwRi8876PdEQtUj9/ZMLJ9iVwTG7tRu7QKfIHNRqQvaDfLNhN+
	 Xv/lVFwr3E+yf4fKJPcIIWcZC821K5zWrWur3g7fFVpc5V2BVa7nMetxPiWEbOiqs1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFz2dvtL;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8133E606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 10:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8133E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFz2dvtL
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8156d20cso9400465e9.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 02:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713538; x=1799318338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LvLgCFAMV9pM32XYSqtdldMuiTBZn13GMPO9dT8Vr28=;
        b=vFz2dvtLA91fvyQ484FjIA6C3CXUGJ2PdUD2UCD2Pe4A1pUglutanYcxmgGoNIfCvC
         8QrKz5BgXGwshAAQcFaob2iV07CTpEopxEYJdmgKmCyj6abngzgrJpFQpdyn0w4LcQw/
         msoKhJWGmHA9P5eyEAyoKr9TxLkMTxTD3WznaPk3kYTvuUxqnsVHpAplx9faPA/N6RXH
         ygqYIK9TvdUr3tYOY9sl4z0fkN7UpivmnQ1XB73lDxKEiGOG4NV4uzpV3TM534f1KizQ
         khWOQv+wTkwAUq5eAy8VXRh29qYvAym6DS8jKyA8MAWOryi4dfjv3Ehv+T93NFy9ab2A
         nD1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713538; x=1799318338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LvLgCFAMV9pM32XYSqtdldMuiTBZn13GMPO9dT8Vr28=;
        b=NSW83m9BvcSMI51fDu6c5tBcginT8ynA3maolJDZF6OBx0UC3cVqdgy5ZxNzlzTmjL
         JNjUjyJ3wOzklUF+CVND2JlTNS2UwZFRRyvBtxgXPC8Y3aqYdDWJ2EEdWwsB5DOpc1wv
         VPUAgGDS+rPJ9MSS2qyegCtdUM44u5H4LI4+JxZ5IG/z5ojwX7gyOlZOgSDWX7FmQkM1
         X1Krx2FG9HlZFjTRMZmFU2liwGvSYNG02l7ZiEJZxgiCviXakzcnFLRCqNZaWGAyJbYS
         2ykVs1evDP5yTKlJwZ4bW7kliuODlmUKV4McPw4/L/cvk3rFpNPKFeWePHqDYeEXa5MG
         5vzA==
X-Gm-Message-State: AB4q+uF2G07aA+VJG37XQ5HH/RvrCEn8YJwtR42kfB81H+bzFy5wteHC
	aHOHBIWDJ8ILohUcHwiECQrgLBz0lYwi0M1Y4G0FeFUArIfDdz8phUaYKh8ZZmeO
X-Gm-Gg: AZFdTZfZMxvxu5rvKfc9UuRnHa0XEA9NkveQuZi+U7u7T+vxmVytFjkeYTwXkRVFYCf
	wK/Mfx/OCzPF0vyFmQD8T0GwTdNkrP9otUtgvigFCgc7zqiz6B7q9fj1p3PJs8eLx9g27UOP9dR
	jde4oXBWxnPtJvXtJQVagPYgfL7doO+VuHpNmDH3qpZ+PE2TBOmCk+fSXAoE1meiEXzZkUFDfoP
	ebjjTMsQOEBAYmfF8j0FNEwpbeKpig6pufpsAtmV/NU+SC8ZTH92Aiw+DWob6VD7qBrneNluGRS
	IJIYJB9N9uN62xSuJrgTTeao5Zc2smDcXoOi7qbX1psDSlKLbbAmRLE1PKGGo8a+BV/atSlvIeq
	S37ZPSp/thperzoykCUwa1s06ut6ny6CullGnNiR+SH53sgmzC504x8F6O6Srk5FpOnb/b6RGao
	UDxbUrONXa2enYUs36srK4VdHYHeF74xcpvM9W7iriDrKgKjqrPIbmBEEi65gLWabZzBiQ+L2m6
	gHSrBlN+dhxTmYNLCEM6bRQxvKHNNo8QfwPv9ohPfwzQuPevTMjC02R1NGTC/4CoGz35LzXZcKa
	TCvJnHboWXFw5bd3UD3No++rS3s8HsN5gex/k5bat6Jgb3w/8SSr11FtrVhONGPfHsruq/RxMAo
	=
X-Received: by 2002:a05:600c:1795:b0:4bd:cbd3:1325 with SMTP id 5b1f17b1804b1-4bdcf895aedmr285582255e9.2.1798713537776;
        Thu, 31 Dec 2026 02:38:57 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b38e:bf00:260d:f00f:b858:8c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm401134555e9.1.2026.12.31.02.38.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:38:57 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v2 10/10] mgmt-tester: Accept the PA Socket experimental feature
Date: Thu, 31 Dec 2026 11:38:39 +0100
Message-ID: <20261231103839.1924720-11-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231103839.1924720-1-rolandschober1968@gmail.com>
References: <20261231103839.1924720-1-rolandschober1968@gmail.com>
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

Kernels with the periodic advertising sockets report one more
experimental feature, behind the ISO Socket feature:

  8268b0a5-0073-4844-8342-88faa9d82204

"Read Exp Feature - Success" and "Read Exp Feature - Success (Index
None)" compare the whole list and fail on such a kernel. Accept the
list with and without the feature.

With the feature and without the Debug feature the list is as long as
without it and with the Debug feature, so the Debug feature is told
by its UUID now, not by the length.

Assisted-by: Claude:claude-opus-5-5
---
 tools/mgmt-tester.c | 75 ++++++++++++++++++++++++++++++++++++---------
 1 file changed, 61 insertions(+), 14 deletions(-)

diff --git a/tools/mgmt-tester.c b/tools/mgmt-tester.c
index a53816adf..efb90b2b5 100644
--- a/tools/mgmt-tester.c
+++ b/tools/mgmt-tester.c
@@ -10809,28 +10809,75 @@ static const uint8_t read_exp_feat_param_success_index_none_debug[] = {
 	0x00, 0x00, 0x00, 0x00,			/* Flags */
 };
 
-static const void *read_exp_feat_success_expect(const void *param,
-					uint16_t param_len, uint16_t *len)
+/* Kernels with the periodic advertising sockets have the PA Socket feature
+ * (8268b0a5-0073-4844-8342-88faa9d82204) behind the ISO Socket feature.
+ * Accept a kernel with and without it.
+ */
+static const uint8_t read_exp_feat_pa_socket[] = {
+	0x04, 0x22, 0xd8, 0xa9, 0xfa, 0x88,	/* UUID - PA Socket */
+	0x42, 0x83, 0x44, 0x48, 0x73, 0x00,
+	0xa5, 0xb0, 0x68, 0x82,
+	0x00, 0x00, 0x00, 0x00,			/* Flags */
+};
+
+/* tail: the octets of the features behind the ISO Socket feature */
+static const void *read_exp_feat_expect(const void *param, uint16_t param_len,
+					const uint8_t *expect,
+					uint16_t expect_len,
+					const uint8_t *debug,
+					uint16_t debug_len, uint16_t tail,
+					uint16_t *len)
 {
-	if (param_len == sizeof(read_exp_feat_param_success_debug)) {
-		*len = sizeof(read_exp_feat_param_success_debug);
-		return read_exp_feat_param_success_debug;
+	/* The count and up to six features of 20 octets */
+	static uint8_t buf[2 + 6 * 20];
+	const uint16_t feat_len = sizeof(read_exp_feat_pa_socket);
+	const uint8_t *rsp = param;
+	uint16_t pos;
+
+	/* The Debug feature is the first one */
+	if (param_len >= 18 && !memcmp(&rsp[2], &debug[2], 16)) {
+		expect = debug;
+		expect_len = debug_len;
+	}
+
+	if (param_len != expect_len + feat_len) {
+		*len = expect_len;
+		return expect;
 	}
 
-	*len = sizeof(read_exp_feat_param_success);
-	return read_exp_feat_param_success;
+	pos = expect_len - tail;
+
+	memcpy(buf, expect, pos);
+	memcpy(&buf[pos], read_exp_feat_pa_socket, feat_len);
+	memcpy(&buf[pos + feat_len], &expect[pos], tail);
+	buf[0]++;
+
+	*len = expect_len + feat_len;
+
+	return buf;
 }
 
-static const void *read_exp_feat_success_index_none_expect(const void *param,
+static const void *read_exp_feat_success_expect(const void *param,
 					uint16_t param_len, uint16_t *len)
 {
-	if (param_len == sizeof(read_exp_feat_param_success_index_none_debug)) {
-		*len = sizeof(read_exp_feat_param_success_index_none_debug);
-		return read_exp_feat_param_success_index_none_debug;
-	}
+	/* The Mesh feature is behind the ISO Socket feature */
+	return read_exp_feat_expect(param, param_len,
+				read_exp_feat_param_success,
+				sizeof(read_exp_feat_param_success),
+				read_exp_feat_param_success_debug,
+				sizeof(read_exp_feat_param_success_debug),
+				20, len);
+}
 
-	*len = sizeof(read_exp_feat_param_success_index_none);
-	return read_exp_feat_param_success_index_none;
+static const void *read_exp_feat_success_index_none_expect(const void *param,
+					uint16_t param_len, uint16_t *len)
+{
+	return read_exp_feat_expect(param, param_len,
+			read_exp_feat_param_success_index_none,
+			sizeof(read_exp_feat_param_success_index_none),
+			read_exp_feat_param_success_index_none_debug,
+			sizeof(read_exp_feat_param_success_index_none_debug),
+			0, len);
 }
 
 static const struct generic_data read_exp_feat_success = {
-- 
2.47.3

