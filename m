Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827641;
	b=fK4vVXVwYYKYxL+6fFHVUaylbSRXr3ZoT83cELtMEmmSTJtochU0MLZKA16fDBqVEde4
	 5bioURGPZ4eFP7yZy8B71gPEP/cr4YtJuX8AxCoxOqh7iza1rTkwE03o8q9cJiZjgpjxD
	 iPS+nXT8/NLev0DoE7EmLDXEfON4Wcpu5o7YYUYah/YolwB50TN8TI4qwpZpDbgUdU/Na
	 Rm9ov4GzCnbO68EqcKWSzXg5mvo5563OvleRRYnjmDm6/dWdPJMNTZOQ+UjS6QuGcubi0
	 DRUNgD+VJrsSGDgwytJzHn7CmBFzpvjrZ2yY3RbI9XNq6N0Lm4G/GnpMJQujnxA/Kzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=3POM81MNDSG3bOUkGfYURxNIzXuTQ2a/bO9fGiX22pE=;
	b=ZDx0LoXm4+/a7blTYwkWtYQ/Go8smIYLjuhQKPENFDPKw0F986Ttj+12J+F9iOJcjVCQ
	 MU6L5hxp+bHigmf/EF1MLXzh+NW1sB56Dv42SntZ8WFWOdseNq6Hj9MHsXLiKXdSXwJ+V
	 8+dTPl905fBy0Dh8D+9FMXNwr/U5w2VOBebpjvBbaLf8LXVD73oIIj07bk+LdYmnzoe5/
	 8fUTOglON4+yZY3tS1gd+wgISd70eG+uo/xAQkq5yLBqfqGCkH0h97rKzEvoqxiHezsZO
	 v0k8AruO4GlwXJi4baGAKdn8jI2ZV+1fxYKoSG5RiyPLbr8JYj3pTGUbzO9ozKRoJHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szpMlM9X;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C165606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 14:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C165606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szpMlM9X
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386ab9ab619so1691124eec.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 06:47:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827640; x=1797432440; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3POM81MNDSG3bOUkGfYURxNIzXuTQ2a/bO9fGiX22pE=;
        b=szpMlM9XB2UTHtBXLVPS7I8ZriL094/8cPm8JET/vxVOG1eHckKfJemjSeJD0gC8pF
         tI1aTAiNPtJIWxFhyrzF0blMHUD7iAzjvAEQCD36kS58Mxmb/MghnB/ne3huQvzuWGWv
         hzz2SFMqJUaZoJ34Xu6fCPtxpefskihfJ4G67sHXQL7zOZUQHzPmTUpdEGvIzQFfybMt
         RTPAPXBt48jV7MerNBzwUBVOEplHMeV0KRI0b8N7RgF+2kSDjAwM88cKRjHQwvtjI9x0
         EG8REWyiaGaERS0HIDH/J9gii8rksrrXETlWh8AFR98eZ3ObuwWidFiT+1B06UJ88HtW
         9uCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827640; x=1797432440;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3POM81MNDSG3bOUkGfYURxNIzXuTQ2a/bO9fGiX22pE=;
        b=0/+jlmts3SWJywqbyBYJq/+B/dWN/dEs/vjlVJL+RJTeOQBxfFbpjb8J5cvDPlDB6+
         JWzvsBfECBe9AdIe5Y2vvhAGHekynMOxPOBonWvnpFAXx2IMWKqwWxdPH355I8+A/V48
         3do/fT9vjczPV7k03rk+EfPNm5lbMZ3RX8sC0CToooNln8J5VFZ/sFaxtmqlOe0MGrtK
         S0azlOj7F+OyT0QHyWNSGG7HAHSqebkuIJ6ojnCThammjI+wnFAUelfUZ2vXYjYaruNo
         Ay/vOODETNWAgs4BxPRmScUYitD4e0xrWT7n9v7cuS1SLntKAlBhSQhcou7TeV7spQaF
         35sA==
X-Gm-Message-State: AB4q+uFJa5/DNJNgLuGaYDMQLhpR0u8s7Va4rVOT6LDVQokh70tSgKnM
	oDG5cIKG9011Kvdzm+VXCudMugyVflM3YTAHnxOaibXl7qnH/ViQjdcLS+muSg==
X-Gm-Gg: AZFdTZfN3+IV2A/cQNROQrvVk4ZBfZD2XduGOACLUmH+GNQRn/xtxy16Jj5ZazEsQ8+
	u8Jvq8LQ55B23QYbEdZ9cqHbDE/MF2wyc9Y0p+WGGlkUWC1/2twHRIuaO/L3u+QamlzMzkXasFj
	moZvtqAUN6v+BJQXuj4IYC9LDIQoogMvVHiKGtguYNAHs1lcEhgkB9FH6VA5iik8ysrBDLzpmfm
	C/QP0t4qqBbx+v0a9gOhnpH5U3UxE93YM1i30EVHvdJ9e8q5fSdgW1y6tJn9fpAyF/2JXw9LJNx
	vvRJT3SHzq7RR6CZkJ5WjuCwMJNIqovP/dux+jIQzjAKx2HLGH5SHNQaR0Ke9g+kII4qGuLb9dY
	hx7NKPfs2gH88Uj1ZLvfEO4BLWZCLU+kN8SPMuZCm/FSqlcshOwMTlZlxPvNj0R+kiz3q34XgGi
	gJjZCZUoGvRiqaasHb2X8gxv7xM3QbfB1DSlIFSki2OzNwcGJImDiy9gn7O1ntEyoCL2yfNVWZO
	6TqCKcydbKNYQWm5mBPJEy7gli7PvOhPsmvru6DHtBqAaN9jmAJtp9AD7n0SNw=
X-Received: by 2002:a05:693c:61cc:b0:387:4916:5f47 with SMTP id 5a478bee46e88-389bc39de3dmr3151417eec.30.1796827640274;
        Wed, 09 Dec 2026 06:47:20 -0800 (PST)
Received: from [172.17.0.2] ([20.168.139.43])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm8689071eec.4.2026.12.09.06.47.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:47:19 -0800 (PST)
Message-ID: <6b1969f7.b712b607.326eed.37e7@mx.google.com>
Date: Wed, 09 Dec 2026 06:47:19 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0349287776693162253=="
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
To: linux-bluetooth@vger.kernel.org, hildawu@realtek.com
Subject: RE: Bluetooth: btrtl: Add firmware format v3 support and RTL8922D
In-Reply-To: <20261209094715.3018258-2-hildawu@realtek.com>
References: <20261209094715.3018258-2-hildawu@realtek.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0349287776693162253==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1236788/

---Test result---

Test Summary:
CheckPatch                    FAIL      3.04 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.44 seconds
SubjectPrefix                 PASS      0.13 seconds
BuildKernel                   PASS      32.17 seconds
CheckAllWarning               PASS      35.64 seconds
CheckSparse                   PASS      38.52 seconds
BuildKernel32                 PASS      31.94 seconds
CheckKernelLLVM               PASS      33.56 seconds
TestRunnerSetup               PASS      760.91 seconds
IncrementalBuild              PASS      31.52 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v13,1/2] Bluetooth: btrtl: Add firmware format v3 support
WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#340: 
 drivers/bluetooth/{btrtl.c => btrtl_main.c} | 202 +++--

total: 0 errors, 1 warnings, 1430 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15070244.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1323

---
Regards,
Linux Bluetooth


--===============0349287776693162253==--
