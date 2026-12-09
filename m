Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797538;
	b=oTD0J8sCjtuSCItfh7ku+4wGVR02eT/TnyJbK00L5HNrjHfETa01ZUs7SoSZ80Z3qzIp
	 QSyA/z+/C1hNZJk5zyFboIoEK5Vg7Yr9oI9nlkPfd5WzR2+h/TVD1cH2j3YVPSla8bMr4
	 Ipj857LBtm9ez27d5+c4Slf+P9XJb02webXQ/KF/c8ivsg7eQ07Pe5+DZFN6hpQAfTkCQ
	 SV8kDZOr1Fvc36Oe9ElSQI/CCuFx3WNfUzAWpRaYLFxHsT4DvI4kFy5QKGYTrjoTmZlOu
	 lLz6O48wNb7XjJZxmQZF/VsUyWCuQnxHIaoiZnGcDci5yGsBa/0+EBAtXbQnK7HPNhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References:Date:Message-ID;
	bh=vmkKjVSz9ZgF//9/HCL2IRn20JPHcMow3NizC8gPJuw=;
	b=Fv2ThNXtdWgYxRUefPPeg2/HU/AxqKc46EzUR9d5D6HLnurtg/Eb37KzCi8QfeypbUfF
	 drJ9V/6iAkh6scVEJxqPQGOlKBhjlJegd1r/vvLNu212AVtzrKnXOURzXBgtlkhhU5zX2
	 dbcZYs8WxUaKAH2YzuyD4EPUrWyJrEArMlpO7WzY1++P965l+Te3edYxnNyiwMOeZQ8cW
	 /8eLy2AFidBRrZeqfvME6CnYvaUQzq2CkdAy4NuR/aj0gMC5UPFjUvOMgXfJ/1LBQ6m/f
	 orDZ1YCxXarag5YMZJvDmos1rHnBdoc6E5OO/Bd6T8b3CxB+W0q5uQ+HxSQFVh12BAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XwhVGE24;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FCA606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 06:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93FCA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XwhVGE24
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f04bea9a93so5963265ad.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 22:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796797537; x=1797402337; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:content-transfer-encoding
         :content-type:mime-version:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vmkKjVSz9ZgF//9/HCL2IRn20JPHcMow3NizC8gPJuw=;
        b=XwhVGE24oNCrW8tNaK8i5F+yaDAAKxmi/DC0K6jcpSvdVXmbRBCCr2iIKVLpkn/g0E
         SO7HZp+dAVU2GbInmHncvDcsw4E/E/9K4evk1XYcHxvPE+YtwtCgtmowRdfoceF95DYq
         Fp9e1M52X2xuIuZBVb2Nb2H7ZhkeDar298zoROYONW88bg2nhimq9WoQyihKNzwx6xSn
         LO3KNg6PDEseWnvo8HJO512PSNhshI1GzVwf8WgvnzFh69UNMWXzngLtay+gmtT/kHx9
         kOYiCwhJPqHYsszhunXbZJ6U3Gl1sq3Vvv+ctRzp/SyOYWN1YewiwneN9nu5Po3t3Gwk
         vn7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797537; x=1797402337;
        h=message-id:date:references:in-reply-to:content-transfer-encoding
         :content-type:mime-version:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vmkKjVSz9ZgF//9/HCL2IRn20JPHcMow3NizC8gPJuw=;
        b=civ7akhLd33J9cujI8eTlg62je6n1oaqkGksOxZ1ajm7N89fe7L2euJllOstSpfcuD
         HlLarh9yVaxQcZ0XG5FWrxk/JCkp2Q4+YukXLq4hDR9+HAm5BwbWMURqp/cEAsepOx3J
         WQJ3CwrrxhJdS34fB//MK4rs1aJ59tsD6ZF0Hvumdqb4bTP3ZP1aVgTIxp87tqon+itj
         ICedI6XrsYZymQdfN+GpOEwr8aYPB8Tca7JVUp3Y5qjfioyXv7LQTQVE6P6PNQ+ISHZL
         E6oGEpWuyYZ66N5WE2oHq2z6wVXe+BUe6fRyTlZx/vbRUrGSqMbUW6xy3xlDVy4Akqc1
         mkTg==
X-Gm-Message-State: AB4q+uG5xztyh1swnmK41T0e5XPYelAFcznVbyCPoQKsvugwYH8+Pu5K
	lRrbGh0Sr5SsWsl2/kYQ9fXzWTGUHpNkNR/gTp6PbBnqaZmgkrw2KBCl1h1gIem67lE=
X-Gm-Gg: AZFdTZdB48B5eDLG30xx+LAE9TOcRahLCyQ3Ta1NJjk9HVTLtNAEAgaj983AcDu3sMi
	QeC4B7dfDbVBLchS95/Jjway9zO/khEeuMmyqvPvFIp6V2LrCXCcceGtH5UnC2y6wXJE+6C/7JX
	ByB2sCcs3yUTb9otByRm5UyWwNYcIpk4qjQgatqNETtLjHXg5LiV8bnuHUE+mUKx2D9Bu0BhumC
	NSOP7SPY0TbF6z9dSkuFP8i2lEDgazUHmsMk7XrjKw/VgBBNpP+sSH7gvk5AF7Adx4CaNtkReZv
	0+iN3iGlGIf0oNP5kWoOvciqe4qTr4w9z9F4//aKI2lwhvrzxnqgnnt2/CDp1SRWuGrbrhpuTva
	HZWqYIj0RtDHMFL50u8vp/aJKs3KXy9TfLFjnNZJuDNbyBchK+30moWf7pDg6STIovz0t99XeIg
	kS0WxXYDirgCmp8K/62UyfcnbXxbweHc0FHiWBm8IwUun8p5gX2JOJ+QnRtRiDqj1VnjT/kAuYx
	qFvZzrifuVinybPxEifyMm6usV2v1M1yizDLSvSY3qh2LcCK89anM0JC+9XtrgXIP541UAIk/rb
	yzZ4haSxZSF232f6gsRzNTtwSM0uFOSDwh71G5+kiei7WnQ=
X-Received: by 2002:a17:90b:3905:b0:3b7:e593:a377 with SMTP id 98e67ed59e1d1-3b86f38cab4mr1929022a91.28.1796797536655;
        Tue, 08 Dec 2026 22:25:36 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.37])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b88468abfasm629618a91.15.2026.12.08.22.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:25:36 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Subject: Re: Bluetooth: RFCOMM: release session socket outside lock
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
In-Reply-To: <6b183904.bfa97ba2.16a370.2e16@mx.google.com>
References: <179672844189.23200.4751312134696814796@gmail.com>
 <6b183904.bfa97ba2.16a370.2e16@mx.google.com>
Date: Wed, 09 Dec 2026 14:25:33 +0800
Message-ID: <179679753317.13856.17222243802972013204@gmail.com>

Hi,

I overlooked the final patch checks due to my careless use of the tools.
Sorry for the mistakes in v1.

The CheckKernelLLVM unlocked-mutex warnings are false positives for the
runtime paths: all current paths into rfcomm_session_del() hold
rfcomm_mutex. I will make this lock precondition explicit in v2.

The missing Fixes warning was valid. I verified the appropriate tag:
Fixes: 759c185d0bbd ("Bluetooth: RFCOMM: serialize security confirmation handling")

I will send a corrected v2 in a new thread.

Zheng Shuhao
