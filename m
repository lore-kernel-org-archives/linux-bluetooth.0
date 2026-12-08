Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749146;
	b=IOuYedma3bVM5OY8HglDMcbJL5BR1gR4jkpVjH0KPvU9UQN7gsYYwMHdzVcfV6hZMwLC
	 VT+oUfXQTR4tQcggBYQPgLKfhMHOZPJylS6AFef4vLPc5CUk9gtusNN/kJwSaBIWp7iR2
	 uAAOCFPPa7xoGPlWM8ByaHRpHiOE56JEFan+LQI4LxPP+7QyJrOl9MbIpyDVUJdhBtDZ2
	 HDKPI+ln/WCnFFjMTr1G++vLRu1zcFsYOIseEzALQauXnr2WGHN+6BtdhLvcFV6BHJAs7
	 zPUOT0w06XEcetUXsZg+RLcuQ8DY1+1Hy1TlUlIsVNLQLnIzLK0HLmIIwN2g7sIdUHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=CVsD/+vM700tPSBxzV4+cCvf9RnVak2UZgchin/Qb3Y=;
	b=ibXO4vQYoCCbymb9mDufuaGt+zuUAnuXr2zxt9dPPne315EOOkwBGlR0DeihvCb9iEhb
	 v0VZ+Px//ZVvw/1bIR+O0TPC0GIMnPfQD7haYQrdMG4Z0eu6xd+9AjfRSpIZexmaLrefV
	 bhRyNWdgrGAPY6vZ/16GkIeyWUKFchItKnoaZm2g6cVvJnyu5kXVVHLW5VPqedFMM05cC
	 Dx3Rt67i8Zrd98/SV05WPu2kzyg4oETB7h91MYFjHHoLfQGwjv3YeC0dbD0Flsz+Rot15
	 IQhOIwoZB83ra4vf1wqLIAj/cdkXIsxOTBXuMJGuhouT2YoTBiHbM6Mtp9TiZDZ9Qmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T+1zj/kq";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A453606A32D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A453606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+1zj/kq
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso7067a91.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749146; x=1797353946; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CVsD/+vM700tPSBxzV4+cCvf9RnVak2UZgchin/Qb3Y=;
        b=T+1zj/kqCYlBt1lvwT2sbp5jlUimRGrnMBfkgY5yIGARcBVz0QpHoBZLX6HQhcgeck
         PzTyX8aR5ZKBYQI9ly8BUKVF3idHxM71TqmElROKx80WRQ8cMRZfM3j+JkR2pv5RAL7O
         HNoWUIr+6BJ4e2NVUE1JSSou1QtAsKqvQW+W+olc2i/yzCHVQeoaA4j388ZNFhG9mHx5
         u3icgKbDwTkTcgOW8DbFDjRZP8mIpTRh1xH+KJDsyx4CQ4wYEVTG/6JgUfj34q9xapiK
         bD9y/r/fRdCKPVu/cP2qaPZbZybJfOrTQbyl7EP7xGcTlXzcZtgrBLuW86Ozkg+2J7cz
         jBmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749146; x=1797353946;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CVsD/+vM700tPSBxzV4+cCvf9RnVak2UZgchin/Qb3Y=;
        b=bufy3YMX01D/OaY/3t/etHHlsiakRfnHu5PPK2v9J/tvKzLPO9WHy/XjkOzyp7KfKy
         CH9EeC7FRjKHi1ZVUpz+NYRA0XRDe6dwOs24ix5q0K1hjIeP/6X2zkMReAJ5V3tjHoV8
         1A/6dlJAECCRakcPuOMsu+cdnD1xMFKEGp0hjpmTSqtPTgG/m1PCxX+fBEkAlKLh9NnE
         mw/ZbtKXYC4Czi6earpCaFWdEZLMDmfJ0H6tgyn2s90edGk+Z3GzCAWh2AmeMPdm3Dcz
         m0aoQnXZEeSSaGntJhdOAhAbIsd/eDYFd2dCDC+dWbdORoY4e2gUzXpzu8nrgBpgaLKN
         0scA==
X-Gm-Message-State: AB4q+uGGZ0RYVx38S+O0sYsJw3CdD6m0Ro/wuKO7vHoiwemymbYFk3D6
	WTP97PQWQ2QxhDHPOGif4xQ87s+XLdps14z37xnjpmWOokLSaBKrjjMSFBzN1A==
X-Gm-Gg: AZFdTZfjolDFrB17OjiFw4p1O75aHx7LbnrrN/Wn96ZZNyCTKL54+ATlhYXJ4MkoIz+
	tDzY10NsATLLpz0T7XbGPd9454jPt+OZ33ct266o2BT2H4o2ewo6NVoPU3PZ7hUynif1EEPgy22
	IpvUbr5G7hsRRoMVhSVs+gK2A9sRuOdIx9Esr+YLMMAyF7zPT/wy8vJTv9aIVhzdFbp/Watg/q0
	QFR1ICpvmkYsq8HkOQ9mcM5XjGf0YAdlvnXV6WpxNRXO6cCAv9/Sf1b931r3a6lh2B16jNMkYF4
	AXa59GO2AQnHBZSts+FROZkd1PzpPbZVBLKQbYlOFd/f6P92su1OeE+hBtMorEAQntKnMoRbpba
	mEtJ095oiEF3Fug/8KoiWNH7HcultjCNiLLT6Qc8LtYI3LiRX3eM4bgTSF3fg0fiKECYwA2h+qi
	H7Q0gfnjQL++LSDXzyhCRQq6k48ZGmSt2Ioa0MPSurdwX2fZFflyRhCSTJBzCSWcSljZr84ExCW
	Gyt/q/9HrKM8lOqVGPCMqAUUjYJMJ//SUB6NCD9K3du+TGT13R5V0IzrkKiXsjNmthwOXB0UJve
	pNQomV4Eg86sMr6yJiMo3pvRRCDJunhnqZUlW1BBBw==
X-Received: by 2002:a17:90b:4c0f:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b86f312e22mr194013a91.31.1796749145662;
        Tue, 08 Dec 2026 08:59:05 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-133.us-west-2.compute.amazonaws.com. [3.42.157.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd1d740sm5166579a91.6.2026.12.08.08.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:05 -0800 (PST)
Message-ID: <6b183759.62d904de.28342e.759b@mx.google.com>
Date: Tue, 08 Dec 2026 08:59:05 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6215137454704884732=="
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
To: linux-bluetooth@vger.kernel.org, enderaoelyther@gmail.com
Subject: RE: Bluetooth: L2CAP: Fix remote removal of fixed channels
In-Reply-To: <20261208091648.26753-1-enderaoelyther@gmail.com>
References: <20261208091648.26753-1-enderaoelyther@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6215137454704884732==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235440/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.40 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.15 seconds
SubjectPrefix                 PASS      0.04 seconds
BuildKernel                   PASS      20.15 seconds
CheckAllWarning               PASS      23.27 seconds
CheckSparse                   PASS      24.61 seconds
BuildKernel32                 PASS      20.59 seconds
CheckKernelLLVM               PASS      20.73 seconds
TestRunnerSetup               PASS      485.12 seconds
TestRunner_l2cap-tester       PASS      13.77 seconds
IncrementalBuild              PASS      18.94 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: L2CAP: Fix remote removal of fixed channels
WARNING: 'suppport' may be misspelled - perhaps 'support'?
#138: 
Fixes: 3defe01a4839 ("Bluetooth: Add L2CAP Disconnect suppport for LE")
                                                      ^^^^^^^^

total: 0 errors, 1 warnings, 0 checks, 40 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15066067.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1310

---
Regards,
Linux Bluetooth


--===============6215137454704884732==--
