Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849456;
	b=SkmAUShKdRZT8zhtS9QbpV3lWeI7LE2FtBUdeSIoERNGGkADUnsfT901KIA+VfX8RzRG
	 TvKDXcRMkQHV/hyJZy3L4iss0GJx2mb+7oWkVJ+pbukGGF9ShSiEsfg6sT+k6Z8iLFa4v
	 MHAkfu+emaQx2HfMNX80yaj2gZVWMl2VeI2vukI2i1Maa9pS5JNVPABCdmjvHW7LEBN2b
	 sDwu6UOq5hGsuUg4LJgeZlgEC2sxoOAVDrTSu7kM01Kb+vrOwlKxdlggAVnq5xKc3VCXn
	 UMTbE7DOuA/d735ADFx8mvYobspu2ssDmiNzBAwE3t6mjtwxC/YIjm1zzOyPL1NwTAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
	b=jefefLFuSoUjYC/qOZFAPJWJ3PsZ+BbgO/zqpICQlW4lSuqjBKCM81a6WTm0hZRvjvvJ
	 Pkfp3P0zOoxxgtn0arZtPgr97ZLPBnv6rv6ouvBJS3JzAR9o0KFDZmqnBO7uQ/MNVGM3C
	 wlRRkSo0KKDaNrq6J4tTPVOW1aVd7zpXhUwXk0P+IeANysS0P8tjx23wvhzf92qlzIZgq
	 nJ3xeew5ET5C4mjvaKxHms7LXf8rWZytIgT4IQc6z2xUcoc2dsHlusbBC2WJaS9+y16ox
	 IF98mT6Dapghf7K7iRKotHc9DkB/uFkWPPUdfa02Cgf1bt6haTSMvTvMh+XH0VXmmhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZt3FGwk;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0141606A684
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0141606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZt3FGwk
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99e0db26c4bso436058241.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849453; x=1797454253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
        b=zZt3FGwk3kvvX83+d+dxRLH+3nFMKp6lusHQassU4Mjn6KURRzlkGmDMv3KGMSgSaB
         sOe+bEr/BjdfN1+J62yFHj/qTFPDrI31vXN9QFzifOwMCPflYcGIh2FbdYUCGqHamsO5
         xzHJx6NCWy5mEptSXSf5gIzyPDiX6cR6QjBaxXUMIvOCgn6w+MKvANp6DDeU/8UY+6ej
         WFUhFOFdm4RPX0IVmw8o4c6x2MxLj2mIW63AbYcWeTD2/f1FUiFUPNI99D5plTkESatr
         IOTU2NIeGnu+BZk4/dsC6ii8K1kHr5mqMeuwyXXYPRVVqz4s1ViFNk/fAjacz68qVtw0
         74Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849453; x=1797454253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
        b=gKkFuU/grOjNj4x5YqJZQGiG0KFyw34RqdI7FJJtEzYQB2OcfjfFXYbugTJTkxRfxS
         vnFJPVtGhUxJJvtYlf7YtU+CAwAGRSyUAORgbktIQSQnrVW70Ijawx7ugStzwM2lzSkr
         RcP7WgBLd5gapjs7TrX/LpFKNdwHGd0V+uu0rdr6eOz3cBTQrmUk8aB6A5dgAKWFEC1S
         iGvVB976gf0NKfHohPywuQJ30khpnlGwAEZcQ4/iKYxabfydLZpYqS/VaH2EMAcdfVlY
         ZDoFzOXEKnC6PJnVhFGXa83zOs4JfOpI/tc8j+scun3VQs2rw/0+EeeqHvop0YyJOJUt
         hrEQ==
X-Gm-Message-State: AB4q+uENSVOmtYpfw9jdg1vocrEcEV5S3HKQmJ8PEwOZU3blYXZ8Uarb
	zsGKP80Zx1xyTsHK8PKpGqCyTmTtyPg5RHQWP6p3ZtcVLGDrH3Qx2uqHn/ljNg==
X-Gm-Gg: AZFdTZc4HC2RcnOE+0daCtBWyd8mB1dWeUN7lcmtsES5bSFUAIjCo1uwAOiqFxQ1fjZ
	g3RTreoHB9mKug++2VDpW6AG1SQY5BvJp71YdQMnha/hnrGLuVYQpNaGoNXi150ZE0iiJPCIpIY
	Oyk/B0PiTu9Xa61HUy3Mvwmb7+UTyZ5ROaH+m+255T6/Hie8y/TdD68fi5gmnnJ1TW5Om090IIk
	7yFx/6cFZKXtPTi18+FEIz/tH76o9TUqF8E2XKubWor8JZ3pnKuzmCamYVwWcDfiBh6RXBEUStQ
	yp3T9YOw5XRxGdvBxuSTRz8w6kKRWdYulo6tOmoFMC+2PZTP870/JpfZYAr6LKkgDlqU4pIaS9j
	OLQRE5YpmY7CbH7NWU85MUXyTjkBSg/E+USxmhJtk54iRFgi1hbMPoxA26f/3rQt9icqk0pPoEt
	cEgzeJjxj5jFdurgqCYxJqljN/hCYQSbbjjDzmGLcbo5C59Nl3ne8t/iMNQPBbnntvXVoLmGroO
	icgtvtMdS30KXyo7mvsRzCtRY5vFmsjIeF1nIL2SGaMB0tcFuB9n3HIRyyh/h4dLxMwPMEUEXjb
	WnoIKHa5qUeuKFWwsc4Hg/GUdOEwoC3w5nvl7ToDMrjWNI3wleE77qCBEmruwrotQaWwdK3UChh
	4/o9FBX+J0MOItcrP0hRm1I92yJA6ghX0Zdi49zZdIbfKj3ea3ZBqSO8=
X-Received: by 2002:a05:6102:e09:b0:7db:113c:a211 with SMTP id ada2fe7eead31-7db48e20a40mr1481605137.13.1796849452740;
        Wed, 09 Dec 2026 12:50:52 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.50.52
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:50:52 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 06/17] emulator: Report only devices with Inquiry Scan enabled
Date: Wed,  9 Dec 2026 15:50:26 -0500
Message-ID: <20261209205037.3312681-7-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205037.3312681-1-luiz.dentz@gmail.com>
References: <20261209205037.3312681-1-luiz.dentz@gmail.com>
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

