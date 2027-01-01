Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764831;
	b=shbazEO2PB5IL5mEzsyPuVkuvSZoZrTH2xHozoNRZHXIZEocYYVT7asMW6HQxx0LXg9r
	 zprQaZXUxztjLBCnzKTW5lnvsgLosmXfbXuJeY32ddb/4Ggf71A3LRSdjHVdshRohudt8
	 ReW9RAQnhMwX8drk8hSv8xkPeBxwiSKexkYdsPJYmjPNmqnjuJD0wrXFP/QkDa9mYHgy7
	 oCfQ4ezKjiPO74OJxrRhqbrwhyFrOSpm/eIm2xnoe9O7nCl4xBACQfuvUCX053X1VFJ3T
	 mPt9nnwtjDwqlq/9JBKYLDD5I85UR5zBs3QFWYAIT9lrDUBtx+2A552JfkqHfw4yCeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=/526AkPVwvbixHv5tY1N+ICGqL7U0eytlTsgFQdzFVI=;
	b=hPrgqpg4Ao98mwlmaQWu2ChRHPNREoaoklAn6qikn5tL89FQKn/RLrcVQVkzhrsBI9h+
	 rDjg0G8E6XXZ2Yja9+XoJgJdqeKTn+5Z8Vl7Jwv/tACsLMFI1ib0H1A84VPWw7yVzavcX
	 RndHATlhtvkDlBRgqiDnyDLpMtmxkXIUKNB2sFXkNnJ0c/tEkRNul9AgmMkonc52NDlJy
	 TUG617VvETdcMmmTI+urMh2a/MOFYuHPIPWnMvGZvJDLxp/Zbti4+YPDqPh7RuLAQTm6T
	 mGJgZx/NWBjJCPwlZpoz1Eq+DjT9DEJRET4Mvw1DKbrmgp5f87OsLvnNOUVrw6cso8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cj6BRPxC;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC693606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 00:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC693606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cj6BRPxC
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86869a01f0dso2580198a34.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 16:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798764829; x=1799369629; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/526AkPVwvbixHv5tY1N+ICGqL7U0eytlTsgFQdzFVI=;
        b=cj6BRPxC2KXJmBWPmsH4USeSJd99fZ6rmEazF7K6+f+HWBZEdaHiwVXANnNdX0yUBG
         z6Uo0cBEN52ML0P0vA4GCuUQRZzeUut4QC44JY630yDrmnj4kXISbXFBx0dL1zvpnEXj
         S7ZCTCFHqRQ2oJ3DolEOHBFyy8BDpGEQVsqKR2YhiT6P0qz7DnUX6g5rdN2gYqr7TDHA
         usiSnYQCjBNEM5ItIkaYhtM3JdtTbqwUPlya58fWhM++jwHLEYeZWSDjMGMvL1iG2le8
         PL2yBkusbuX3rzW8GY92qCmkOAhFlprDNvoJuPz38BbBIlEM5EJkknOWlv9+g7DdX3NZ
         mdRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798764829; x=1799369629;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/526AkPVwvbixHv5tY1N+ICGqL7U0eytlTsgFQdzFVI=;
        b=ab5FZ+bBR7++BAIlcFXYwlANQO+jrOwol1b8VuBkgKipJGHWGuVhao//dX5YsKBjKU
         WUaz1hfuHPlWNsxFgWoJCf0qKD/dSL6HX178hFZCOhh54r1lBLp2cAtux+PM/HAZX1h7
         IqadVKM+USzgyishOJAIkiBB+QAYNKL/fXwZeregJSkcAaIXfXka1xL2vjItmwmfsec9
         r7zKT86rlXVPiPGeHi4lgBA4BXyR60WQQaf5gtqWrUOQUp/ZIWgouW2ZuqkS92jvfgBq
         uRX/E3lk9MfxxxLevmJSgOE7/rupEyHzkKk8JzdKqlZzzVcyo+0DwLQSsZMN+mXXWAYu
         Yp7w==
X-Gm-Message-State: AB4q+uFHPjGwJgtqS/RjdoKrBNF7cwxhjdtxfOEQSaoLQ1XxGRCuO//w
	FVKJzoBt6PoDDLiAiWXaWIY2nUcmiBICdMJHcBk4IilVfr7Wo9JOxz6Qbk6x0A==
X-Gm-Gg: AZFdTZfFfVoHKd/AquswFPeoJvt9ZUtde7JlaRA2eCTZwVLavkrqaS2EuhwjoRKc/p0
	vRsAp6q40eI9DTM7BK0Y80iY6nS39F0vkR54fQJMyu+6w3UpsM2CnG8gYDRDrN10rmHRNPCe1fc
	n8Az7MlcWihLPQYMXLPk58e7EgbEAGIeRu58dgAklgIYc/n1RezamWrX30dCW3cYfHJ3+waW57d
	YLglWjxJnANRF4KOGFX2ElChgtEDajpE1gYx4Nts4P5kxvO4Xl83IhqLncnrZWXNZq6xaPo0cE2
	gVcv4qPTWWMfCwn5cKKOr8AImn6uZuagOa9blVb0c6wrdRRHG97n8+qK7bAIDqHFBhxTh/LBy7o
	InJ4hF5HM0mdlpTztBHLlHO/eYpxP2R4W4Dd9L/At+YwapJFXW1BRsupY8aTaxtJkq2ljMW9SSA
	Tys7Dz92+1Ole2XSZpDDw8tXqho4VYTfmXANFKW8As9/jyCjb6Yaf5KS9GdlUujcwQigpwOC3Yw
	1sGG15Vl5RTawQxfV2PdfDa3XJTzG0u4gy20iOuNDatcrU8KvC9+kJblLdCooNy21y86GPd89yd
	yptCOiJ1CHS3VV6mLhHyuS4xlJOCM2hN
X-Received: by 2002:a05:6820:1999:b0:71c:2125:580b with SMTP id 006d021491bc7-73ac5aef9camr23070659eaf.51.1798764829514;
        Thu, 31 Dec 2026 16:53:49 -0800 (PST)
Received: from [172.17.0.2] ([135.119.109.180])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6a89f9c8sm29613274eaf.12.2026.12.31.16.53.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:53:49 -0800 (PST)
Message-ID: <6b36f91d.054ff420.29bbc7.0c2c@mx.google.com>
Date: Thu, 31 Dec 2026 16:53:49 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4686614163264487466=="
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
To: linux-bluetooth@vger.kernel.org, sariorkunemin@gmail.com
Subject: RE: Bluetooth: L2CAP: Don't delete ECRED channels whose response is pending
In-Reply-To: <20270101-bt-ecred-disconn-v1-1-5f19bff8f00c@gmail.com>
References: <20270101-bt-ecred-disconn-v1-1-5f19bff8f00c@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4686614163264487466==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1258126/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.58 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       FAIL      0.26 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      22.72 seconds
CheckAllWarning               PASS      26.42 seconds
CheckSparse                   PASS      28.26 seconds
BuildKernel32                 PASS      22.92 seconds
CheckKernelLLVM               PASS      24.28 seconds
TestRunnerSetup               PASS      537.58 seconds
TestRunner_l2cap-tester       PASS      15.82 seconds
IncrementalBuild              PASS      21.92 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: L2CAP: Don't delete ECRED channels whose response is pending
WARNING: Non-standard signature: Assisted-by:
#155: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#155: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 17 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15138738.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: L2CAP: Don't delete ECRED channels whose response is pending

49: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1488

---
Regards,
Linux Bluetooth


--===============4686614163264487466==--
