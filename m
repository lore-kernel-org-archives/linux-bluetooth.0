Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215979;
	b=XVBGWfs2NVoPjeIGUHTZ/qpYK3Rf4axlsg8bdutK6VMc6QMQdnDT7Ol4w9hkjkiz1eDl
	 wWQZZ8NoiTjRJSmNfY9aCcqWbqnLpV05slBndsCChHTIDlXByGGLQOx+i58Rha3MU2oqx
	 ixm6goWrydj7lv3IbonhQj+6QwKyxIhMEG1o+aafRnsdBK+wuT9Ip90spKL7PhR64g+v/
	 kTb+IHGrKhCSthxBy5ubYw6A4O1zoZ13eiBkcoBIWxlFIf7sQJFRPplLaKNYVQfehmZdB
	 YU175YtJcoLDy8TLAe/grZbF9NUbVF6su2ZDjsbegu+a5P6mYfoVlNxY+q6D3GUVPqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
	b=qIb5suegPMWQxmItJtWL7a2BTt6WZ6VPkj1K77UpOCb3F8fy64db8YSLa4Q6KiZBeOJW
	 mKbHhQluwqyhOGbcplTAMH/aJDNzo5lqYx1w65LFyxCtPd317rjTXQ4t0tq0Yf4IadyFX
	 gG/UOeCnwktpM9w5EoCl/TdcOP+LhDju5CDaVJefn0aHDWbsII7vTkmv/GVgJ4P26T+il
	 ltr7sroHutJ9hARFwArhY95bB2Yj6H1tLPFyEMdYanEmAmP6jBN6Fg7EDIuyG0Ebam9zB
	 CcFAqHEbUDGPA3LVyVpKAhOMvSQjU3F/PpQRYTlrH5OuTfzZjNpDWyp6XgyIS05XWzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDNUwtY0;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9854B606A338
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 12:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9854B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDNUwtY0
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so10740635e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 04:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796215977; x=1796820777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
        b=lDNUwtY0Uxouo8lBouBCwhTExa9xYuEBWEUaoQHIG9HuFDvPvjzKxWAGUqKhHqXE6x
         mYe52GEqvjc4AdUfEJhR5Reb9h6niAOslm7deYJdJEhgi53+1ImkeL1O5V33VddHsBeI
         /CnWIgSg9cB52R/ka/Z/qBJJRwX6FDDyCp0h1ySsR1gTdCzuooMGerQ0pC2RVdHbJQ/D
         Ti8LvnScNlODAo7KAbPaZEWg6vrAECz8/iNwBSKXFJVPUA4Dvqo8OiBuwrKDlteTohEq
         xSfPGeZApH+ZD/LcUlhNHAA9zl+mVkQ9SYp7xo+5lpORA/+yOapiRIEPOJx0jfdsaNdZ
         fNDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215977; x=1796820777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
        b=w6UtmOFrKqPhrwkmfwmJfk+VKBTJFNDs6YQAvMqmciSOVUg/72JncmPiWQ7PPry6ai
         iKM3OuDa6RSqUCF2TZBVCYw5RqyiIIgJQkTwdxMbQT+zTODprLyER1znCayp4NdQDYBs
         ipIh/kUL4wWw412+1ni3vPXz7wt5LSTP6MmTHrobk/L0javvMWWXLx41dZAGvG57Eagw
         GozNhGt8PsZ0swzy+sVTxmGN/R2izD6jdjb5umcaE5p+iR4qfyDA1SZ3ef/63uydddVS
         YmL+opP2VG97MJWyjUHIghg2X8l9pvmheRWDFQ7nYCe9OvG8url58+aPd2ihUwLQMYDA
         x3Qw==
X-Gm-Message-State: APuU4Z+vMHhD2plEMSW++bV71LUc1rYGV961T5gLEPJlOOdWGv8La6NH
	M5pbbLMVE8Xsq/hPWD9aZxpb1bX69r6Qu7hlx8r/uq2R7KYqA8VG6pXYJLhQ/kAU
X-Gm-Gg: AZFdTZfH6InnZM2lpa0DyYtt9j9DQy/aN7W9HC/niFiFnMUDJ0wJ0UWvPMGQSgNSHzv
	Kr08408sDyAnk9V3MCwnI9ReAbe8R/EINJdJMjshFUvltq6Gch4NCy1Wk5D+z8/mGjVTF2bvAf3
	1inddpeRpkEnUf8QCsj9s/hlq23cbP/XiJOYM1h8bYtrd3AtwTqYuUOqsthFFPfMP/HQvOJTMFW
	hz/yobQumn65cpKU8ttI7WA4TUFfP/vFpW62yJv/v1cU8rrW58tK7aASwWtLRkL2lTRBlBdigjp
	anZEmuJ54M9nlCHjtwB4u/VX7vAaw4WXdUGeRcriiafGDD4jSCRoGKY7TyNkkj+tzYDuGtChtcz
	Y3YpElzWf8YqsLXVq0nsDV6s7fNZfVCDdB3SLChj4uTSFhQNcmDFiSj50oMbH9Q4KVOZTzYjXk5
	8r2O0fsASn4+/4DnYIK86rxihGFSzn7fPWF/LkzPH5YcjifOQW6/X9zD6Zwv3NhNC6RYFYvd8Fe
	te3pbbdpCAu1+Tkv1M5XxD+AJwjvCMuG8k8poYqBXFGTXp1bsJkwLk9zCeBI7i3FAdRoNW4ocCg
	uBGTxDpRcozQisuq0QgIpMWyfvHC0n5/ElQ=
X-Received: by 2002:a05:600c:154c:b0:4ad:5ec2:d3b3 with SMTP id 5b1f17b1804b1-4bb887f43d8mr779007725e9.1.1796215977135;
        Wed, 02 Dec 2026 04:52:57 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm441538475e9.4.2026.12.02.04.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:52:56 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v2 4/9] client/mgmt: Fix length of byte arrays with empty entries
Date: Wed,  2 Dec 2026 13:52:36 +0100
Message-ID: <20261202125241.348452-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202125241.348452-1-rolandschober1968@gmail.com>
References: <20261202125241.348452-1-rolandschober1968@gmail.com>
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

str2bytearray() counts the empty entries which two separators in a row
or one at the end of the argument leave, although it stores nothing for
them. The length it returns is then larger than the number of octets
given, and with enough empty entries larger than the buffer: hci-cmd
sends octets it was not given, and octets beyond its packet.

Count the octets which are stored.

Fixes: 95e89cd2e4f8 ("client/mgmt: Add hci-cmd command")
Assisted-by: Claude:claude-fable-5-2
---
 client/mgmt.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/client/mgmt.c b/client/mgmt.c
index a7069e5bb..bdf1bbfec 100644
--- a/client/mgmt.c
+++ b/client/mgmt.c
@@ -2398,9 +2398,9 @@ static void cmd_set_flags(int argc, char **argv)
 static uint8_t *str2bytearray(char *arg, uint8_t *val, long *val_len)
 {
 	char *entry;
-	long i;
+	long i = 0;
 
-	for (i = 0; (entry = strsep(&arg, " \t")) != NULL; i++) {
+	while ((entry = strsep(&arg, " \t")) != NULL) {
 		long v;
 		char *endptr = NULL;
 
@@ -2418,7 +2418,7 @@ static uint8_t *str2bytearray(char *arg, uint8_t *val, long *val_len)
 			return NULL;
 		}
 
-		val[i] = v;
+		val[i++] = v;
 	}
 
 	*val_len = i;
-- 
2.47.3

