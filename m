Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632478;
	b=uIj8N8nWIW9S9V2IR6f5jbt1zmXG6aZwhTZm7JnM2snkyYxXFCjTWyI53nvXG0rnfYAW
	 xrjuiOnYAzTvEc9rLC2DosYBtMgO5TUL0Leq7R6kxX+JWIJiwRnbt4hrw0kOYHEILofkJ
	 5pGjN4iUVKb9uiDw/+ccHQbyUbnDg2LdJ66UDI+3wLJy3b9jzNNbROHx6MO9mn44182aa
	 1njJz/8fD5iDmIqi+mVIqeMOYSGnicf22Z3vbVi0zsTv0vuOcL1WksCxttXDqtUtpKQKr
	 5GyjwPdidIwF1Vofsc6x3S1UVl8zMNAOIYzov5xfUF17P5WCYPfOKAj77iwC36TkbgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LvLgCFAMV9pM32XYSqtdldMuiTBZn13GMPO9dT8Vr28=;
	b=5TYF+N/lYCjC1bbr0AaSaw+5ZJCo/EAGEJHPeNeckDRn5KXu0iA1tQw7/E7dYHeiuUSy
	 KyE0jT3QsPvq9oJTkLYN7BalbPyYMHgWMWSP2itJPNd6KKkPtxlnnbGdsVpLZxBQuejS/
	 VnpUlZGxfh5ehgyq2Av0qBBIEIZA7splNfY28EwTk5fNZ0ulrt35GIofG4kWDGeK7Jwso
	 NZM6lpCoQJ2Ngi8nGOXmtXtvvz4qFZtA/ivBula//3IDq7G0ibCRjuv0kaQmOGM4SXNXu
	 xbhcHAVyccdeMPvyb0WM8UNaqGElhSCXJkBEjVlVXCppQGQLtCjRGunTab2gDO6ljJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6ibS0Jj;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7647606A685
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 12:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7647606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6ibS0Jj
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdd0335d30so7066645e9.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 04:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632476; x=1799237276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LvLgCFAMV9pM32XYSqtdldMuiTBZn13GMPO9dT8Vr28=;
        b=X6ibS0JjBZg7yayrT1lGX1H5UkegbASCXNrsVxn2EY5LRKQVeCs7YBZtDaIKUx3EbG
         yCCze/9xhsvQ/Mzn440DkOXriky4h6OORI+76vIkdvChC1RMW3K87Cfy02Qc77Aq9IWC
         MzVKohzHauGCV2ubOj1KigULVdh0vNunTa+Yb9n9+lMEwkGm+fSfTrhP+oYt9bgM/0Gp
         sn3NkaX4ep7v8a+W8mwIOVIsTPOVoRok2gQZE/vovk9CkrRIwCsSa0DsjTPceVPBsGKa
         kejge+ru3372PJR6eT0Ow083XIbjMJ5R5RDOFMyUiRXbiorViwhcotVASfYttDGKw4uN
         MSZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632476; x=1799237276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LvLgCFAMV9pM32XYSqtdldMuiTBZn13GMPO9dT8Vr28=;
        b=ldkXxIyW9uHt8oEDeb7lyJ8n46e59SvPEsF6D6zi2GwwOfjAUu1X/3w6zjgQxYEtYr
         6EIWh+D44mDvznYzZew3FR9lR6QZLf0cNmqblt6pwLboIgXyWzXKfnnlnkiTR7aCTA+y
         sK5mWeLuNYCiKD8ByRBNGYk+b8Y4F0i0N3lf2WyR3SJwDP/wSOnOKXKX/exEl6wAFppR
         bKrp6W1xewHjAwYxIdVyl80LrUJm9QQKfh59ZUkPIpHphBlL7vsBP7ff6S2iRbZv0Ta1
         73tJdd7lIjeAkyCP6Ksauj9y0q1YCuxpoUtWM5FXtmYU/G7WY/IQwdxCQ6LX2kHrhoeW
         GlTA==
X-Gm-Message-State: AB4q+uG/RNmVrkredt3P0W+Q3oEtTFG85Y9pXZdb5X3eIQs1tOCSaFC+
	uJhbSZL5JiQ4BJ2YBLtRg2wiI/zprUXLwS1XR9HfJK3Hpvn/2OFVoqC01AYjaQ==
X-Gm-Gg: AZFdTZeHLRDvb1PtQjRPjggGE/Gej2trc7xaJ3cVPz7CISf0AT+JGoYPf4cX2J1OKc8
	ZL0x6s5oMC92IHzeTzoKGCmSbZynXQkllWJtD4FIe80dB6PKP7C87GphE8IWvLV2lOtQXxhVnT5
	+dtVITGD/SS5BV1MJF4WaiOr5u5IZrj26rd9OPG6EiOJwfW2WIaFyL2iYvIFCHC/ORtsT+Qz2hB
	qEgOp8BjGcnyTWHFvZcWuTsTdJ84HjK44IaiiZcDUajBtvkZDFa7oiMmFZrT31dw7XmVbS8D0H9
	7TToymq9+xvKF0GzKFT9EDLozJ9lkzLfjj9MHJ4awaOLWbMUyNICMrRB0lMiM43YagRLpur7Dtb
	GDnG+0Mkd5+wCTZWlyJeQdkvSZZRKQPeceukDnspo1Qo0Lfotl2DAaZECcx7lPNsH2JbO8/sDdA
	PH2BeAro0lmnv1OMH0KLKhv7B6LsF4V9XAUS3iTejKa7kQPVJ4ev04LsTAMjUzlr+ZSGwZso1YQ
	u9qLMw0LMxRkIsjF/BVJnF0RGfQcVrMg/WjW+Ay3cYJSzsqjjsr1AVBQomBXWUHwIsCQC+NK5yA
	G+xcFW26OCi+lSS8Jt6UCqp59Xvxy4RP9AW8dPZXNtFeClF4gQfHXoOC3AXYuOFfbJ/cpLAhvVZ
	P+j3I1cbdtW0lZewlWTkQpQ==
X-Received: by 2002:a05:6000:2913:b0:4f1:506a:d7fb with SMTP id ffacd0b85a97d-4f1506ad90amr28730906f8f.2.1798632476109;
        Wed, 30 Dec 2026 04:07:56 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm50194183f8f.41.2026.12.30.04.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:07:55 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ 10/10] mgmt-tester: Accept the PA Socket experimental feature
Date: Wed, 30 Dec 2026 13:07:37 +0100
Message-ID: <20261230120737.1566024-11-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230120737.1566024-1-rolandschober1968@gmail.com>
References: <20261230120737.1566024-1-rolandschober1968@gmail.com>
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

