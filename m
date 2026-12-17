Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531646;
	b=hdYYb32kHvoSzVnz0iJJnBtC1Fc8AFpVfZO0P1T7MwVr+HUNuECQw3F1bNt1R5Zw2qcx
	 Au3/7HRI8AjZJroNA264LN7bv6sjvkjVaVhaCaM3Uic/sTl/OhGIbCcwCl+E5RuQTt5Bj
	 7z4BzNfZYh3ZOGPU9WygFYrjoyNBl3GwErGKllxyPUMLJJfHTiDegEXofN6IZoQ72xfzt
	 ksooG74bXyWeKbqb6HuZdbxhSkEntKm0WplG0OBPHPCWb2qhq5jtwLMK3zfTt6i0PFwtj
	 eeRuX6CxFNV+B8ot1jSbZN5QDZr4kLW7qnwQwXUctcuCmGC+lp5cq4zIKw6b/rKIdzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MBTjSOaM7k5My/bdx0kPUXJBHvmmeZoTlqsPryvxNJI=;
	b=hm4nMpBIgtCTdfufIBg133265+sAMAWtfeYLkQg8SpeXaEyuHKd2RoYLd9our8aqK4MC
	 qQv19dDJ7CxKRSLNqqUQuyWayZW35nEx4sXTvEz4Z0uCgU9HyiGs/u8fXkS6vRKBZSF05
	 qXMbhb7vQY2oRvQSi/AvPkBrB1DpBgTHRCQRyDz7efRVQb5SYVDQ0QCMEy8fbQHifjqxI
	 11+JT+vedLzlNV5Gg7hVO/RAdkxfww/WeL2jO5iyqWdUNa5IiHI6YrUEAySP3S7rPCUAZ
	 nrgxZpUV8ZOSecbrye7hMIPDV3BbP5pc/yfx6PqyGMlePoLY1Wkk+IVyqDA31TioLfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nAQW9H2d;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1D0606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A1D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nAQW9H2d
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f0390b0faeso656500e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531645; x=1798136445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MBTjSOaM7k5My/bdx0kPUXJBHvmmeZoTlqsPryvxNJI=;
        b=nAQW9H2d2SGWK8hZG7QkeP86u6JlwdMSGocFsQ5pFqZ/X/1bUd1D+BF2054CFM2FV4
         XStObfXv6AiZ1fBuwFipYIbgkpXcLc4aSmY7ymMbE2yS48KcY4qydIWy1mfXmj5KUA9k
         6hEWKWddNmhBJqMPfkoUCUHCp/BmDVotHRFQPBQEjw6MPdh25aZj31U7QiZxsbaR0B/v
         SyTagANPVUKAeHm0OrBhBwopK3sxpltoO3WnpVaqBCiuq/k6o/Q2HdPURZEo7nBjw5SR
         6dYugeoWMWIXtfXGLnsLHROpk75yvtuxwiV1XufcQC+0R7I1DFg9RSdS64XiWpBXXJin
         +upg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531645; x=1798136445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MBTjSOaM7k5My/bdx0kPUXJBHvmmeZoTlqsPryvxNJI=;
        b=yalKq2NgR8nErtE6CljM2NIUdQIU1Gd1J4e/1wBv8jLhbiVp3E/CPBZs4zaJ19ZoVS
         Utm0SnuEhoiKlWFQyENQkQFPb4DLwhzYGmWI4Re3A8kOOYJ1+Fo4r+iNn+GAHdhDrsPK
         MClCSiR+oSu+4Ab67I4pmCCRDJ0yBLcSiUpSZuVmql6F5U4xSeSk2a+91a+60qwTw8Vg
         YDf0v8Lw2SJCznMzTovbV5bFo70cxzCa31DoVaiSura/0rIaXCvW94kg9bwm9vQLp04O
         0VK+FcDRZG2k8Lj3yaoV1CHWv5VEO886nXxSeGHUVWC9t4ao0kAq7rYhstUsdVMlUOIy
         TWsw==
X-Gm-Message-State: AB4q+uHEtwP7ijytQXeEEy1i6Ql2qSLlK9k3NI8OFABdCAlSRKL4DiW/
	fjgQE00pMNsZdU50jQtBMkZxtQr28m6Ffdd4AhuHO3YRuzBhHYG4/IqSYg6ewQJ6taY=
X-Gm-Gg: AZFdTZeFvfm3T3nydSU/AaPFREstJNY6mqpREiA9DxE2CAj3iOOvjf8mYbKZ7tUY/eJ
	TU0zRVRhMVK7pKif57Ec2s6QMND6wYPE6ThBCXlzWTO1zFwN2XhRRHU2xWke1RFP6cNfcGGfsJU
	v2ATjDfI9wkj5gtBDBK/54HZBJGEq5OZ4Hhdhzy7sL8+7c1bS014QpIHh/MwFJcDMKf2e351eGv
	jj2yPrYZDjWdsnwMLlrwTkacxzYtjsdhQqDP0KCsbIZ8eJro/Y6uZnRaCVMs1c7THbUWUe6j/f8
	nVn2QwtwR4pn/Aut6TN5G+HBfQ3f45B3fLbyk5tbiFq7yL9R+6dAUtyYE0ue0lM9Bu9MLy3w7ow
	8SqVWJutp4uwT18svbfPQ2IFGaapMUPagcgnqa1+OAZkwonH4IJXkADa74refY1maMuW28T6h76
	mCwJY1r4sUAjqMUbKvPGZ3p3eqwt5Q+LJMyY7zKXdfEYIDZGSNItXneoFDeuyUdfH4pjTrMX759
	/C/RvgKtqzcL5wIgdqSbncS5tohwBWpYqiAr6rpvUZ8iwLDaZs/36OJTj1MRDE9VeZ0mpCKsYHh
	JSQdRUJXbRHTthGJ3GoBIPbYGUrKIDi+acBPLbaK9I7wA5m54eFWvplQzdN797G1J33W7TjmtpV
	EQO6fqOCA8Xb/zV+jZuXYa1coOasMUKU5S+mGgWjvYBC4H/S+ZFq866jIrojeZDvWrlxQOFgzZd
	x0
X-Received: by 2002:a05:6122:4f91:b0:5ea:9ec6:72b1 with SMTP id 71dfb90a1353d-5f1bfb864eamr1608990e0c.23.1797531645080;
        Thu, 17 Dec 2026 10:20:45 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a16918b6sm2878295e0c.0.2026.12.17.10.20.44
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:44 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 05/10] client/player: Allow prompting for custom capabilities
Date: Thu, 17 Dec 2026 13:20:28 -0500
Message-ID: <20261217182033.965384-6-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182033.965384-1-luiz.dentz@gmail.com>
References: <20261217182033.965384-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Let endpoint.register prompt for capabilities even when the codec
has built-in defaults. This allows scripts to supply a full LC3
capability list on its own line.

Assisted-by: OpenCode:gpt-6.3-astra
---
 client/player.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/client/player.c b/client/player.c
index 932338ef53a2..8c7b6467eba2 100644
--- a/client/player.c
+++ b/client/player.c
@@ -3719,7 +3719,10 @@ static void cmd_register_endpoint(int argc, char *argv[])
 		ep->preset = find_presets_name(ep->uuid, argv[2]);
 	}
 
-	if (argc > 3)
+	if (argc > 3 && !strcmp(argv[3], "custom"))
+		bt_shell_prompt_input(ep->path, "Enter capabilities:",
+						endpoint_set_capabilities, ep);
+	else if (argc > 3)
 		endpoint_set_capabilities(argv[3], ep);
 	else {
 		const struct capabilities *cap;
-- 
2.56.1

