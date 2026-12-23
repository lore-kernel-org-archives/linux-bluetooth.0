Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047122;
	b=p7oAWVcQpcHkKvL/6cHhfaAEZIIAkQRj4JkETO6+Nc9aHJqkMh+ZKMfQ1JLsRb88iKYY
	 aoasmtlU2IFYl3/WJ+kLciXjcDl/GrOU8Yv+fpKdAl99gqYMC2dpB4PLmPWcl/nJMlfi1
	 Avcr6FzOjHtNxIcgmA4p2oZig3pnegtafnR86Upu/rStmW21ArcMeY4QZfE6vOOaBLqDK
	 e4aMylmQ+hWWLr0ZfRodrkcQt/+TC6AG+8SReVc2lLS7phi5uCtBBhoWfO4WvCjQyxX0o
	 YpHyMwm0iL6qvCluHV0MDQczqRHrTYTjs2ViRcLhUg2eJOqXZc+CA1gFDviQZWYu25Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=HUCp3yRUBaBzZTCtjDjm8pWao9xsteQ0tGxSovCMYFY=;
	b=ASPGY/o2KRjIK6WoZCBZTH8VlGbh1CwqLI8i+vsuNMsSmEl1BpHzXbb134WckQIMLKZr
	 +sq4hfd3cSy45W66rlypFdkMHT8wP7w2WyQcuNSGrAfQ7fKyw7hEWMKXpTFMpIfZCMTae
	 ZRXAj627oQBTIl3YDKQFFqCERxh/M/Msf7ZylOVI0brMXu/fjF3cCNgma3kF70FDIpD6Y
	 QEJWCpExYHjTKDvUwkjNKhrLUg2IPTJI0IH9ct21+Jhi6qSxb6mKiVwPSgRt5ieK5HpYF
	 wUv9O9ewXLD7+Zuw2fUljkqIIsZcCIY1cNBB8FtMrivdG+/eSVBxx0W7vRDWRWBn7bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ig7IkfBI;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3469606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 17:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3469606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ig7IkfBI
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa699ce1cso3658038eec.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 09:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798047121; x=1798651921; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HUCp3yRUBaBzZTCtjDjm8pWao9xsteQ0tGxSovCMYFY=;
        b=Ig7IkfBIT+TZAX2w22tY4yzbgPiqeEbQvGJvIr9Q33mB3PofVY62MoHMj648CxNEZr
         4PYSeSLMtQxgeX316LKGfYaPo/VkauF+ONuNte+2W8DUc7VqiM9Oo+F7WHKfc6djhqy0
         ga0Z3/F626zML0fLhAIbCjEg19epCSZUJRp2+sTu3hvRUdIScfpStLCQkVmV16ezlVbT
         etsJi3AWuzWDbqcA4ZjAppRHb4W7EaaNge2c4DL5NvSKyly7od2LLg6qmjemSfJaAS/Y
         HKTHsz63YfGzBpy1fSk+zGtl/1LgJzbDsbhdlVAFJM79SdafFUEbJUriLGu/p6WayMAs
         7tgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047121; x=1798651921;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HUCp3yRUBaBzZTCtjDjm8pWao9xsteQ0tGxSovCMYFY=;
        b=STmdNRYJgLHreUVeJCcNOpybEiraCxuSA+fxfpJAvZb91Hd4PqHCJ/+YH1K4RDZ8+V
         IxlWWP2+RY0ybcA7pFOMrIo5dNujqVD5QYIPeEDYJj7NtOIH+omsLRQAvnzyXdXSUCP1
         4QZHtB0yOYWlBUibpy2wAZUkwWvlEC1wVrciBvcTWMROzUqLik3nw51HY5HPgAcnEaOe
         YmFH39IM6AJFOv4S5vUdqWcZ2ryJn1NDab5T/U1oPzJaNUFVwOmLTrV5sTaDp5zUWBVG
         oEPLuL6UMCzS8UXDBDYKOOaO0YQo39XO8jxBE0pFLQCISMz2SqNRG1zpcoCNHbD5LrMT
         JdPw==
X-Gm-Message-State: AB4q+uGLVx2IqUNs9eagVbwDSd2HwFnp5e8eT7yPoSBH7AqDAPv6pgcS
	OlLx7IMd4Skv4pxp4YDtFEeOCm+cawcUx/GlkkYRqT7MONtVfYCPaZf6UfnvOw==
X-Gm-Gg: AZFdTZfkdp6+D9bYX+QIP6B4WU2R5y0+xyE08kHtPcZX0Ama5B3u6BPDXouNNYlmUDX
	5KGLrCCYhI7F0Q1kIaBIz6NSeUJCb6v7KPPtf44rtVQ5KS7FgV5azh1+92qUD1jS6DbKBTxpEkF
	bIBirE9YWRFG8OgRlPqx8sSPzC9AEMgC74YJrPqXOigoIWeSpvMyVaT3iKn5hFpQXoeqRkw8hqP
	Neezt2fEomwe9zGrLhWZj4axlQMRl6pU8ptsLLF6xqlgM0lUPUXU6HrBk6bzLpDkoSct6CnrN1V
	VKjvOWf4UtgZLYA7dMtEmyUqtYc4rNkGGf3KwEvNWz7eaBkoruWXDD/uz2dMpUaGuTvNooEGBNo
	e5NggczttoztW+1dy1dX01xbViXkjJvXyW97sbYPSxSx/jrVB2w4nwYFl9AZ37qkAktv1wolnmt
	1h6SbpV9DFlc0ByR4n2d/fxhiuZD7v7eHFbiGH43Ai7jCUWRLTLVw78/6jaZ1Jh7dbbzU/F358b
	hTdss80NrHnbddWWeyO4ar7yBOb3QkXUJEXtt3IEBPdf89SK7AjiLPt1IPe9pNvuHGsAi9YJgtJ
	1eOLhjhS
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id 5a478bee46e88-38b278c53e8mr7384490eec.24.1798047120597;
        Wed, 23 Dec 2026 09:32:00 -0800 (PST)
Received: from [172.17.0.2] ([52.160.138.75])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm42730130eec.22.2026.12.23.09.31.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:32:00 -0800 (PST)
Message-ID: <6b2c0590.f2c05935.cea1f.655b@mx.google.com>
Date: Wed, 23 Dec 2026 09:32:00 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3376006183422578985=="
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
To: linux-bluetooth@vger.kernel.org, bailuyao1997@gmail.com
Subject: RE: Bluetooth: btmtksdio: Don't abort WMT command wait on signals
In-Reply-To: <20261223163059.3461166-1-bailuyao1997@gmail.com>
References: <20261223163059.3461166-1-bailuyao1997@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3376006183422578985==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1252457/

---Test result---

Test Summary:
CheckPatch                    PASS      0.54 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       PASS      0.23 seconds
SubjectPrefix                 PASS      0.07 seconds
BuildKernel                   PASS      29.76 seconds
CheckAllWarning               PASS      33.12 seconds
CheckSparse                   PASS      35.14 seconds
BuildKernel32                 PASS      29.11 seconds
CheckKernelLLVM               PASS      29.60 seconds
TestRunnerSetup               PASS      700.55 seconds
IncrementalBuild              PASS      27.01 seconds



https://github.com/bluez/bluetooth-next/pull/1439

---
Regards,
Linux Bluetooth


--===============3376006183422578985==--
