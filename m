Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842998;
	b=qFqFYpDx4Sx1VmnErblJtJmQdB8k3MCy2o7UGRz7OrAKhwWpC5GW1uW2N6zzyyv2W4Nv
	 CasJLdQKFBdLyFxAT4wTKOg3xOTT/2JpkEdofWnZNmovyQsqKJdS/y+CgP53XpWUP1AvD
	 lcjCIoS0ndI37+oxJCsk0dkUVhDdtWF6v9xAKKP5kqG/25AxS5fRT4IoGcHi0oO9VA22b
	 L30SuVQEjegiIAY/vPfPuYVpL26qoThLBi9OMskyDxz5ogD86AO/VHEZakuf9Wq71C/H6
	 FuNyc/0SBS8f/4iHv7oJy9ejKsSiaxmqyVIhNlgscgDC7QYkPcfMoaDenZF2MFvYDAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=cnCjYefcTEzlx01sqSqti4NdaUQnCebOvuQkcgjIuj4=;
	b=NACtW3NceBulRuuvC71x4kwUcNOI9TLx0S3dAAqwHIyKeQMqJR+tmWQqGGxd5dQGjMDz
	 l0y+OPg70HHh6/R2SLa8Lz7HuxoEa5KENNK6V1K5lhg0MzHJProI51P4n2nREhR1ZmkJS
	 Y6AAeaNd9MbQT8G+iCRwL/nT2PZux1qg0YdEgtkWVWaO4UDjYOKkiVsB0747vsUOhlmcT
	 wPLPGs9BA306fLSb42mUj/9e92YATqVw7jI2t4vH2n8UKfr+Qiryu3bfWbMkuBb/8Tmne
	 TIve63tAmsj2Ldespdbjlrsy0gGjFkAd5QhKu+rG9eivqzkb0NW8wwtla7PvbXR1NGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcSiQMcf;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67202606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 22:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67202606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcSiQMcf
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2a394335so12028495eec.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 01 Jan 2027 14:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798842997; x=1799447797; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cnCjYefcTEzlx01sqSqti4NdaUQnCebOvuQkcgjIuj4=;
        b=KcSiQMcfeBkxp8Z1+izhxRbrH/oR7TYdv/B/Fn2975o+mscGHqlBW1HYFW3XvszzOv
         DECEGk23/sWkwHX1LLe8zTOV0v+PgmrIg9+oGujk3Qetq7mly55MLktJ8s+CJulwzSiR
         S1iG0zLfEk0kTEPiALyTMEmz8GkFVVJNTtVXX47+wjUxkiydTF7p0VudJkBdL03IbWf5
         d6IaNHbokvf01hiHUkYPVp6B3pjbzWL6TII3txGJZ57BgpjhYFg8BHIylpoxXNEKV866
         2+Vjd/+4I68vyN8m+acMXilf3NmvgWPTkriDviWTkoaAGBgtBf6pWzppNZ0LI5Q+evuS
         QrjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798842997; x=1799447797;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cnCjYefcTEzlx01sqSqti4NdaUQnCebOvuQkcgjIuj4=;
        b=dLunCqv5DkUT5ltBXoaMBbq65OV2P4fkDYLbnp2bedxYzg1C9pkCPCeI5OzBDGso5n
         i40ZSmUsHxezLHLvexJo2mCk64wmrY8XzlkNsmFT1EjWtOwSB9JELCfg+tlIcxViPPnG
         5oeuTrZtI6q3Aj8cRm7lkSoe7fvBBbRtf3B+B8VTD+QDFqxI6R8U4RUPQIoBXPiQIO7N
         wh85Rof3V4UjpNg+uaNY0Q0Fm/8hG1+hL1PQ0luMhKPUIe/DtUTkEpJ7MeDSyugJHcAz
         QJ3dhR2DcIxG1cP3x9HyfSYf7Ed4xB/Ol60glpwpKkOn3ufQ72gN+qw+MzOeVDg7BjkE
         yKHA==
X-Gm-Message-State: AB4q+uEC+l3Fwcbc0wMjtRFgVz6nyEL+zvJFm0gc15VZ8u2TvfOhsas4
	JTZvky6mExmOtRcMhJrqew9JTXEu/pcgcmYQ8IDiHVo+/O9O48b1HqxRerEE5A==
X-Gm-Gg: AZFdTZeaO9Z7x9DYy/AjZXGBnzBjlZC7szWZEbBXCuyweLSFF6iyyPrZ0LmixKPjH0X
	xCHtCxB/zsy8VlMJ4zXPMHVMTr2gyJn+1bXOKNmxOcGywl24EQQ7ZER8yf8eNuxRg+HKKLFeKH+
	pO8e64RctQ11q3HOCH1aBYMIQCDcMm/1sqjVBT6GIckUTAz26KKNvPVY4abnmYGYz5QJIRQbOuW
	XFqIolPI9b8dli0CmRY9Ppo7Pj2z5ne6c+XD2mmg6Mkn/0ouJDH1/dwbG+al9mr7K4esxphFr0l
	22Bwg3+FQr8KncB9yYnjDAW7H74Wmb1oxb7SSLjPdlqXPiVW3YqFE4amHO0qylCbQq6aIn459Fb
	yAN14BpcA1IrDnhZ94q2qbsv13xiRXcQHZkRqjYs8j1VTChSksFpmQkfsh3NJMx45ICl/bOR6pu
	fKeS3DCe9Kck/DH+/iwhzxocCUXqtpzCnTZtHV3mVo/xObgkhOFYjf5WscEk8j3Rfxweeqv/Ul3
	kpSik7RHHJMa/hHRl0RbfaFksrUtE+mLC0SCcJGGVQv/8avbCMCddcWnY5YPnVfLeYKok7WRZLd
	/qGs+9S97w==
X-Received: by 2002:a05:7301:9f04:b0:38a:500b:e0a7 with SMTP id 5a478bee46e88-38b1822f3a4mr47436209eec.9.1798842997309;
        Fri, 01 Jan 2027 14:36:37 -0800 (PST)
Received: from [172.17.0.2] ([172.182.225.193])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm80792406eec.26.2027.01.01.14.36.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:36:36 -0800 (PST)
Message-ID: <6b382a74.9d88073c.1bb341.abd4@mx.google.com>
Date: Fri, 01 Jan 2027 14:36:36 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7875857255744953389=="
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
To: linux-bluetooth@vger.kernel.org, anisse@astier.eu
Subject: RE: Bluetooth: hci_bcm4377: fix completion ordering issue
In-Reply-To: <20270101162702.167482-1-anisse@astier.eu>
References: <20270101162702.167482-1-anisse@astier.eu>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7875857255744953389==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1258467/

---Test result---

Test Summary:
CheckPatch                    PASS      0.63 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       PASS      0.25 seconds
SubjectPrefix                 PASS      0.08 seconds
BuildKernel                   PASS      31.92 seconds
CheckAllWarning               PASS      35.16 seconds
CheckSparse                   PASS      38.23 seconds
BuildKernel32                 PASS      31.26 seconds
CheckKernelLLVM               PASS      34.82 seconds
TestRunnerSetup               PASS      751.08 seconds
IncrementalBuild              PASS      29.47 seconds



https://github.com/bluez/bluetooth-next/pull/1492

---
Regards,
Linux Bluetooth


--===============7875857255744953389==--
