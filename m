Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738716;
	b=qewKJAXs/x5uNhgoLkL/SsmVfu/ZXrTA4PE9wcxOAN4RBNyhXt3zZP9bdM1xA6P/Wz65
	 KrGu0sb0NBzROqVCPTLDMaQwFRU69oV0q9l94uQHZOInqVPb5aBXdRsCsoOrEfDA8DfUV
	 Z3zIzPU3ke2FzKNW8Ow/SXZwbLMfAQ3bsx1D88yuzMvA8h/rg1RcRFAFaIqX3ORVPdE8l
	 Ceg6ZK4uKK2LSbBC1PLpXqO6EuRComY9E/sz0aPuLtDoTZlT5NlP56ZkBg4k8wxGJP+Jo
	 mXnVpecHZB1LKBVesm+Mc4fZnJXv0GGjA5GVu0YHbeNU8Itdqz8cv4bC/uPo8WyHFIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=+hhCKVHndN7d5mfnNJpmLRLUpox0z8h50PSmqopUIFQ=;
	b=V3DmAQqPkoErBvRGrCWmRekD7qpK9HOtWl0+MdlzmNKo+pr+QZvEExypIsJStl6YS7FL
	 Hkjyp3rzw9NHNWNppl/bkk1gudUpLxnc916bn9arjQZLqqBL+NauSw8nHGOAi8ukWYqDs
	 YdDkduvfGnDVldoXTpPYOaeXC6icMS2GlKUGGMWJb47GU48W/QfaaIV84tY9wgVTlMAvP
	 Pwm2yROS2eBr/H+F5VswMUenzeUWn7RbOiKp42M5UnDwtBaOCN/Rk0etaZj1MAIY//Yjb
	 XjuAVzIAsDqfsFY2kYsp8hm84+TzxutMge6pKOramj1hJxTVJvor01M6amLt68hR0BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyOcdkzw;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2DB606A690
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 17:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2DB606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyOcdkzw
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso2937608a12.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 09:38:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738716; x=1799343516; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+hhCKVHndN7d5mfnNJpmLRLUpox0z8h50PSmqopUIFQ=;
        b=nyOcdkzwx/zxH4nThvdQdweKVr3lCUc1ahNTir/C/ieFnNVYjJyMYbBQEHOSSnoO89
         J03Gp4MsTenmH7hAKx6wt9Z24+qwaq6E2V8+HkHlf765r4yScS3mk3DhqpdTr+hkHlfV
         uidssay8X3s2lPNksZ1ZHsUX0rQJ0u2nleaaibebA8Jbgp/trTD3d+qx+s5WrE7lL5VN
         9HH3gwUOivUAo0TLbjTRsmsLdpFIQgSTPs0MZ1iF3o+HFWEJqjAw3MgRgPZJ2pLTD3BB
         /fH/v0upUk8sFAgZ0ft4/+vE+6u8NSJXgV1Kg3mExby7n6kt8qRNCeWEoq0b7cmTq+2W
         PlqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738716; x=1799343516;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+hhCKVHndN7d5mfnNJpmLRLUpox0z8h50PSmqopUIFQ=;
        b=1hUhuCmFHuv39BYQeC5bK+S/cUR6agsJ4u2V7/V2yyL/Bt2F36ryR6VP3bgyU7JI0A
         xxcDDk5s23xyyU1fI4Iv+X7S4g4PE4kPpfUsMKBdGSGR8cf7v8B6bYc4/K+gH5mOm1We
         +RGB9eV++fHP9j8jBsAf8dDX2weSwuE4DRq72KPxAtqB3Zj4BsX7q+WxTuJE4VA8cP3b
         eVx8f9BdESsyAxuDBpx6Y4Neszl48s0Uko+8Hjitz/ix/M35nR7IxCD1x0rx67AafvCK
         CfCdECoxRRWvMq1Y0TO2x8tS6+jQtQLTt4W22/p3eoFNSSmSdPmQLnarvXRdzj3bBQ2F
         2xvA==
X-Gm-Message-State: AB4q+uGY077xTAHk/A3b4WOq8cpwOjpaGN3eCZ9QQRe9OSXMgtRW2vvg
	wYlVCsQ2OU5EQ2iyd/X6Y9xopxaDDpIR2NszoNfSeDav7MfXhaNCjACb112JOw==
X-Gm-Gg: AZFdTZcZoLZNvIAgsBf3UPAFWyA+gwV+or/5ZkmIMxRW/EnOUMqUCwhkm34JV59HmnD
	dRI7TRNNKaiTYkgS+b3fEh3NjTuC7H9D/mvxv+K/9Hiev/FAQK8c0JAACQhI67sF4U4nPmr72IB
	aKesyz67cLGv7tJrP7yErxY6dD35lBapGv+Tcpz7z5zOF+RhkzeKmPA9anU0N3aef5HD79M1SMi
	+xVu8U/5lasvFAvQ/0txgDxJ5kys1TP9kpB7TaNs/+EGjECGUKZ5KBWZ7FVjWi0xTY4FkrzSO5+
	IToKvzzznpN9wHz7VEh6FPA5RJHnNpStveFae3Q60YGTISMfwKeNbEK7DlcGXUH0bpaXcIDQwfH
	UK5ib6Zd8SEYrSPCiFfBzgTU9hu2ax0aQ90zStyZkCT6hLAyQCLoNisbgcuSpBHZuj40JVuaFGd
	2K6Vn/MpU72BTwiBRm5gvCjYtxQXo93SimkxhJ2M15FqHjDPq5+TmzJg9he4EEm6k53If58gXES
	YrOskxiSKrmL1KP1YlUpm63yXUHi44X2lCbanFkPMouRdgSe1t3de9Rjhi/1DgDISuxnoGymF02
	gazB/44qaA==
X-Received: by 2002:a05:6a21:3290:b0:430:952a:eba0 with SMTP id adf61e73a8af0-430dd41b5f4mr27701101637.44.1798738715694;
        Thu, 31 Dec 2026 09:38:35 -0800 (PST)
Received: from [172.17.0.2] ([20.99.236.254])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d361551sm26143908a12.30.2026.12.31.09.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:38:35 -0800 (PST)
Message-ID: <6b36931b.e4054466.27bb66.fbba@mx.google.com>
Date: Thu, 31 Dec 2026 09:38:35 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3918959799639815727=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, rolandschober1968@gmail.com
Subject: RE: [BlueZ] iso-tester: Add a power off with a BIG
In-Reply-To: <20261231114822.1928884-1-rolandschober1968@gmail.com>
References: <20261231114822.1928884-1-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3918959799639815727==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257797/

---Test result---

Test Summary:
CheckPatch                    PASS      0.31 seconds
GitLint                       PASS      0.18 seconds
BuildEll                      PASS      16.93 seconds
BluezMake                     PASS      239.45 seconds
CheckSmatch                   PASS      242.24 seconds
bluezmakeextell               PASS      78.54 seconds
TestFunctional                PASS      1652.43 seconds
IncrementalBuild              PASS      244.54 seconds
ScanBuild                     PASS      887.05 seconds



https://github.com/bluez/bluez/pull/3125

---
Regards,
Linux Bluetooth


--===============3918959799639815727==--
