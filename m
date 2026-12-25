Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184901;
	b=OIXujP/xSsGb3jxyWuqZwnaRaswvIR5IP9OiZljCj89ZaVJIDnmaRaYx7fXThlttUcpD
	 681MKiKMR7i5i0sfDhzmUx2p6h2mzpUPvBMkm61j5XwETd243Nvd4Tum5N7+SS4ecyVHJ
	 JSstnQDgECmjKXHWaOD5lcEIX305dnL57tSFEMdCQxDQLD8303Brg6fpXY7zm/CvXSRj5
	 rYHvozb2aw33CwQrdu75f2gMDY0lzLtN7jZJ+RBqz1T+IsMH6rp0n+65Jitybj+sBVUuq
	 DmXPyBFv5qRQ0xA6MRJe+/PA3fNYv3dUm4TmKNic0Z/YikxSf4ys7ZDTr3kRi3RJTBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=S3aTuS4s/d255ngGsESWxu1x3Q+53iGUGqrsKJq5xjw=;
	b=MIlr/QWbPQA3e0OPQI3TtIA/jE4DD7L9H5PJ3RPXzwi2xw5dMRikPhJV1p4WTFV5hUa7
	 h6CJKcP4cZ/R1wsgUhGA9jclIYO4wpd6LaVrDR9wdyjINmYINHt/FhRjnFDwRbU9ZyGlc
	 FyFmikxUnbTJFJ6/HC38LyJhXxCCdeBo0yJ051I16Gk5CCQJdps/JvKvqeaBJzmtrTvsq
	 aATI+0jDZZD14vc3Qv8CjCw2C5scEskPftrdFbrc8QdSNbpig5BrhZigkf1JPGn7ytOw3
	 biJxyZf/bGnmJNUSb5dXm8SMnXGNw6jlQy77KzwKpk54CjlaXMqwL7pbSZEGQlDOYHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqWwNyRp;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C1D606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 07:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqWwNyRp
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5603e0fe3bcso35444931cf.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 23:48:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184900; x=1798789700; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S3aTuS4s/d255ngGsESWxu1x3Q+53iGUGqrsKJq5xjw=;
        b=oqWwNyRphTVUd/bLcK7BYSK9AApZdHBt58ZMTbo1bPrYP/cp9PExHyAbox2k1kWlOD
         +amxTfhHQ4uq5BP8rN9WjvD6sljbxLi8QXHtHe54HcsjCoHp1jjz4twGjAFeyI4Y0UW7
         5Hq4+gxq6mMOaFwXQ5HA9efd1UO2IquuxgsxJSPC0uONBKt03VHSoS9IDXfPRNsO7j6r
         2qXqFpvcLHYZ6xz3QqqCXcICzodaTVRGDGP08nwZuoBUXJQixgYIyY1R3ygqQyKerSsk
         boS/psjH/ktt72y2cr+vff7StktnVuHZXOFd7dFLuwtH9r1J4bBxKK3zScAdrsjMY1TX
         ovrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184900; x=1798789700;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S3aTuS4s/d255ngGsESWxu1x3Q+53iGUGqrsKJq5xjw=;
        b=E4ECst8NMrc0dC/SLHZfSZDVTn61nWDnaNt72rC0o4GaC9UB2X+S7j8rfqMK19T9Bp
         bsjiplMNCpYRpln05x0CSJCsM8CVj/7nfYA0Agfu7eniMAKkX/X5ZK/NCO5eSdUrH04u
         mEl9mAtKieqVMyzCHAr9Q+4p/Rvxv6+MTTrSOBoZcAUUe8qnnmuGUrr8d5p4I6lYa656
         34iAKFfr30nczzXk8tvBYbNXzkb59EbmFi8TEHOAFPDbU1Tzo5dc+BfnvfPs0UBjd8XN
         MAmSAnARPoWBrNZvnpEF8KaTH03vLxD99/ORafDLh7bAHaL+Y/QVOhoEfHe4PFhLnutZ
         r9sA==
X-Gm-Message-State: AB4q+uGW4eFCzNL6Kn0XJPrEJJP63qC11dk1bd8aRtUgQ2dQJGY1ncjd
	3bG/KIXi+9AvXyPKYQfnz3tVSa5NyE2QEkga6D+B2ojeGuS5WZeRyRyLcpG66Q==
X-Gm-Gg: AZFdTZfflcv15Oe+zczrLD4zDTOK28v4JL2TMRaiAeIdbsQitf1B//5Pjr32vbarSYO
	B0dd/Rdm5hLLt8esNLI1zHtbsEuIiZCXdYMBEgs4Dan92k0B1JQp5dVKQN/ZJyrSfGJEy+FMmrL
	jeRCelu1JBzaHZ3xK8Q289N0uknfNyiLSEO+fOH51ePezMgP5AhvBMSSTbREjpJh41/8JQcoShS
	vKA0aLOV/I4dWbwIzCLYXqOfoI8zkanJLx7rrbalutcIEgBBMiOZjrCw0T2EgvBp0j6wty0L1W+
	Ibe/NTa6K2izEEOfsCDNjlCh705aebyRV/ZE8JWUpJ4xwd9OlFEepu9Ygfl0uCJhHkzN7OERw+/
	49x6p6IXWirHYTdY+J7geFOauOLySjLVnJ96RZRQu6ceQ1b/5Tc1GxFMqSCEqeS4ibneS7dzeeB
	8xVyw9SdT1jf9sfrpbn+UtdeY4USJeishXAPBReTts+qPRdiGGCIntdmozxQUrHV6lFxqn7PgSy
	DWAZD+A9HBQoWKVO/VkdQ1g52FDhMpFzufN2hGZhnTaMVaICRZYXLVvhIQsI5T9pCXP5eHPnQ45
	CIY3p4WxiN5QFAGTd3dbw2C8shnp7iMQxmpK2zHpp5to8z2Yhg==
X-Received: by 2002:ac8:5dc9:0:b0:560:3d47:68bc with SMTP id d75a77b69052e-5608f46d454mr194610791cf.42.1798184900350;
        Thu, 24 Dec 2026 23:48:20 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-41-210-71.compute-1.amazonaws.com. [3.41.210.71])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607e13a235sm126384211cf.17.2026.12.24.23.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:19 -0800 (PST)
Message-ID: <6b2e1fc3.cd9f137e.12e9a6.3a03@mx.google.com>
Date: Thu, 24 Dec 2026 23:48:19 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8032006985686780043=="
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
To: linux-bluetooth@vger.kernel.org, zong.carry@gmail.com
Subject: RE: Bluetooth: L2CAP: ignore close on deleted channels and guard hchan
In-Reply-To: <20261225032210.1684255-1-zong.carry@gmail.com>
References: <20261225032210.1684255-1-zong.carry@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8032006985686780043==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1253519/

---Test result---

Test Summary:
CheckPatch                    PASS      0.59 seconds
VerifyFixes                   PASS      0.11 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       FAIL      0.29 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      20.51 seconds
CheckAllWarning               PASS      23.69 seconds
CheckSparse                   PASS      25.07 seconds
BuildKernel32                 PASS      20.71 seconds
CheckKernelLLVM               PASS      22.51 seconds
TestRunnerSetup               PASS      486.01 seconds
TestRunner_l2cap-tester       PASS      14.90 seconds
IncrementalBuild              PASS      19.37 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: L2CAP: ignore close on deleted channels and guard hchan

35: B1 Line exceeds max length (129>80): "  [   20.935979] Oops: general protection fault, probably for non-canonical address 0xdffffc0000000003: 0000 [#1] SMP KASAN NOPTI"
36: B1 Line exceeds max length (87>80): "  [   20.938000] KASAN: null-ptr-deref in range [0x0000000000000018-0x000000000000001f]"
37: B1 Line exceeds max length (111>80): "  [   20.939330] CPU: 0 UID: 0 PID: 276 Comm: guestd Not tainted 7.4.0-rc5-gd14d00a5fea1-dirty #3 PREEMPT(lazy)"


https://github.com/bluez/bluetooth-next/pull/1446

---
Regards,
Linux Bluetooth


--===============8032006985686780043==--
