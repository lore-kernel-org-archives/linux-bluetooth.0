Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937124;
	b=DWGwv01BIs+ZvXEZo/oxV428mf5CtG4AqKqKqs1lPm5rULrah5AhykeXkh/8mPTNIxZK
	 mD/2ECkp7x3cJMA+QVlapwBwYHAGF63WXSn5DsnhM5rfSx/lpVGfSjAldE6kvfK/QXA6g
	 oWZITVI1ZYlPYRkCSW6L4Kn39KOgFUbmGgaLuMIp3PpVuOaOfV0/etvzUpa9YgMJQ7TOg
	 yOzlo4fPsis+Sk2V2tSGXXL0wjC6WDxo+4YhB7lahROhp+/Z26hwKcO/15Bv3Zh0B0/iw
	 ljpVG/Ve8IzPQyvQ+iz0meamwIkFVnrjbDH+h62nHTrx41X1gbakk6HzlZ4DbooiN1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
	b=EiB0Eu5xt51rXwHzoi+pM/ISF19zqYAY3woooV0wA9jpO5OdSOaWHtpu3WKGGRmEn5bb
	 UW6SSznmeuY8N3yJRspTn2GOEd4sr+2kj0zBUccBQmQjK1oKeF6gM594dxmmn0V7FRaRL
	 nzUee798AS99j7Qb+MLCfyXyunt68gTCwbBLtW8mzZyYpju22dljj8AcjutB1YP85hHmm
	 yh2UGDOAwKJP7RszyzDaA/QF/QR3aQr34QmaWEfc816ZJu26OOWqhkv5typi77Ktq9CXZ
	 35Vmxx+HeyMaZT0KIwYbiRYpaMsG+bL+cHCO7/CEEtg3+FFwIFqxHMLQswySQMlD8oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckxsOEop;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1E0606A331
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1E0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckxsOEop
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f01145a64bso86331e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937123; x=1797541923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
        b=ckxsOEopiDQu10NdeqyIth7OyZzd9O1YylNqr0zcfUyy9mS/hoRUDUvOsQFh4OE/Qp
         6s0pr5Czvz8UdnWRLOj2iyzsOkseiLz72fcbOl6YjhKfGo4gjZ3JlSsCei6esx+hVaIA
         1y5XjZ8dSxFSJRz+1dQibwCbfntkLmxr6Om6yaVMOTy7ebeVapPkLLK2XTOdgIQ7XlY2
         zmGz4ITRTIaMmyyG5I97dsSTIZrFRUhd3RliuxW2ClSTZG+LWsUUxDUF6WGapRK6O+y7
         b5YwMA7Fw7O8r2YfoTY/E2hcVjVMraAxqhQkBpwCPRngM6dt4ZgVJDp5PHzSFu6obITB
         AZ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937123; x=1797541923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
        b=sWJWAb+JixoEZYoZ2e7kSBqoIoeYiaN8jspOjPL3y/xqC/h6xOI9Z16OET/ZF3T1M7
         9T1ZutuwkIu+Ulv+VaBKqU5Tm2klD1vZjJmvEUVbbiHClAqRTX2TVGD5xg6t11oK4sK/
         QYNgzOQrXxu/hmSsABt5XvOoWLorKdPHJdy6oq7C7/cOwQfT3x3OlZpKditJyTRmJIZ2
         Jw6MdZdwlY6KHJgJpmkG+D/pAMnn9WDwHaF9OLsbPfpW//X86eaHzLsNxyMxSBgQzmo8
         gIQl8Tft5eCVYxi/ROIGswcPuwlKMKZPit3QZH0HSfjOfO2ciahg8XGJLeVZIsmc82UD
         Hmgw==
X-Gm-Message-State: AB4q+uGcOgnTTbnicmVu0aV4up5p+B433/U4FNVwG1Y5q0Oc0V3/6eNP
	rXK+bZEgtqgks7KscqjYsiURSV2QJ0kcGISVumkWOJkmjkBAI8ZD9tP3rqMlOJLm
X-Gm-Gg: AZFdTZeFzdCWg6k6UhxkDzq4PqT6WOjrqwaRYDgahLFIjiZGkqkFetBBDiyni0fe9+v
	wzB3u9THxMJPMgX5uVUbLr0Afk8XfwmKYmQfvU2etu+YntT1din8Epbk6vxGHXJ9mSno6A8Sse5
	gRWF88N3BJ71CbaIl0EdwXy2jyYHj6E5N2KpfLqHisE76ZxDWFCZJwReP65elgZHcR2E8QyrFmW
	Ja3O0r1dApspoMqmmJ6KmtCnqEQMOdW/5ix31ctC1Kx9usZfi20zeDOFlSklvs1yoW4oeDghxlY
	vd5ih+DbExQo8ltcm8irr7B0qfE53DR4PsHXSB+HnY+gHYeoGqL6FxnaFjWGE8YYeVtIXgIjdzP
	kblANyuLrYjN/jCAA//x59pUSsYhzGq5733wsd5loSCUztp1FGTyOEKIXWMwKrI+SuQLcBiN4SM
	uEjAzfdGrm2MpEpNq6vEQkoa5JzNX/C2WoFTT4slbaPTV4M/PT8/asQgfw+x+keC8WwdDt0LJ2c
	iaL8FgXlkJndgyUGP+jojk1p9ZovhR6JQz2qdl21wPfyc4joC5w+iJEaO3iUL6mESTyugPzKP60
	PlbA3M9sGHZ7GK45tPaaD2Agd9PSOPO2dS88JvsrDzveFgSGYLuCFzcO66jDD6Cy3zlC7MSCC/u
	VQCvqrXlvadC86LBBn3mMcU2RJHzgmUoslvEn11LRuoODC7V1yYknCAI=
X-Received: by 2002:a05:6122:1794:b0:5f0:42e1:d0b3 with SMTP id 71dfb90a1353d-5f0675ec2e2mr627765e0c.11.1796937122910;
        Thu, 10 Dec 2026 13:12:02 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.02
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:02 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 06/39] emulator: Report only devices with Inquiry Scan enabled
Date: Thu, 10 Dec 2026 16:11:14 -0500
Message-ID: <20261210211148.3821870-7-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

inquiry_callback checked the Page Scan bit (0x02) of Scan Enable rather
than the Inquiry Scan bit (0x01), so a device that was connectable but
not discoverable was still reported in inquiry results.

Fixes: d5be1cc111dd ("emulator: Add initial version of new emulator")
Assisted-by: OpenCode:claude-opus-5.5
---
 emulator/btdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index 7c630718013d..58c4eb722fa2 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -1041,7 +1041,7 @@ static bool inquiry_callback(void *user_data)
 		if (!btdev_list[i] || btdev_list[i] == btdev)
 			continue;
 
-		if (!(btdev_list[i]->scan_enable & 0x02))
+		if (!(btdev_list[i]->scan_enable & 0x01))
 			continue;
 
 		if (btdev->inquiry_mode == 0x02 &&
-- 
2.56.1

