Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435296;
	b=GUfKLgtdpHAOq4m1dCsjBPLlVNRda6SUU8fBPi5WVJ67F/TPWJrteH/g8KtalaT1UNwf
	 JFOry72AHDgAFH8QIlSaW2IEFW2AtvqmsA3L4bTJ1fImO/HqYJdk2ep7a5Cvb+NkWTxdk
	 PWMPlN7fdQ15UDCXZ1leODuSEpjmTM754E7b/AmpM8GGySQxUdHqFa7oliM9ikQeAaRTk
	 QdMTSwlePTUIIokoPuz6cXaObrA7ik0gXUjXkELyK929ywfcjAuCgOnsAs/Mc7Hz3guT/
	 w0p/L7O6UTkQ7A3KSuVMdBAb+NtBL9Id+PT/jyW+tGEfZ6yrDJGDoc3lG0FJBEiWtMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=vuy3700O7ATzNJR+j8OyeaYROjhy3mFmSIVyCaynyrg=;
	b=wLm0K7e2Qlm02muzW2B2MB+dygoYx61StJHg0StlFpao0kJ+v7Ftt9cck4rfwFr2mTrX
	 lGX4suQWxDz4KqCL7W9LPYQfIg6X2UYpUf+KNMTTGeuxSL0zJYlJe0TLpYro8IjNkYXzM
	 W05aApoA1k74qTyvBJo0mat3xFXF3K7zDQWMRZ4PyR/yaQvEvxusdrg0w0v6/ZgZ+7+WG
	 iMzhzhUn63KGnQ0mDTiRD1Z9hppTLrWyaqwUxgwcv7hbzq/eepVSja82toY3lF9tMnk/W
	 9cF0X9v6A4zQ1mlnVzcQrBDOn+vMEfWkML8TietD5o3no8/VU5sgN9HkE935YWKqOmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqwtppVM;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B54606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqwtppVM
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1242239a91.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435295; x=1798040095; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vuy3700O7ATzNJR+j8OyeaYROjhy3mFmSIVyCaynyrg=;
        b=ZqwtppVMER9K/LCWEef7Doh/1OWm3UwmOPZvWE516IjxtrS1iWEpeGGDr145HJfpKG
         1hBCN8luI6fTcZzILQ+7/NpXWZebM6sjcIgMaXG9+fGU3Uc3U5+ltz2qMQwNq0ZPsRFG
         4UfkefA/XWk6ByLY2619GDAecZqzwNA7IwOSxm8A2mWeiuN/P9GrK2awABr8rQSk54jG
         xRBkVuU0ZhKvCNnG7HeBpGK55v70w925NN1Kc4Pn8AQ+PxWWnBSw87dqbDKvBciuRpqU
         EQ+Ij/pEXhixTpaY+jD0L6QHgyLy7owgLAZxEn7kWGvj1Ru27PWi0qLGDPJD5dB2q+Hn
         NP+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435295; x=1798040095;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vuy3700O7ATzNJR+j8OyeaYROjhy3mFmSIVyCaynyrg=;
        b=H1tOJI1HoKSSCQ1qegQdkxSOjCKKFvsNZAkMC7+mHgfwQjS4pvZbu5H2l0isLJac9N
         YyG8knS4pgnQyhmT/6UiMIRWpCQT5tKz/O59Blf8gwvZo83PkWu0/1NNkfiZYmOYQZlx
         ZAqgqtoseu6YevHkd/athtNCKA8luDk8/Ul9wHR4a1Z+H6ufx7v6suNPPMA2KPa3Ls/M
         Qk4aXUJSWkutNtir0pxvFSO1fM+xT+QfocmMx7GhZ8fGITXTEIy4CsnB/hS8k4yFYsfR
         DKdBmbeEiKOSwvrd/tUnURFquQ3fYa3tM+FJWkDmZzTpoOwlkB49c1jVDHK1mATQALeI
         UawA==
X-Gm-Message-State: AB4q+uHZNPfVzDF3XZQmhmOCSUBfc0AyNZZcuB0z6uGLj4Q6z6dA+ixD
	x7CK1ZYp8wHZiyWmSFPKM0xfT/4bLPbKhMohP1t+28C0nVH/Y8FbEgKKfzeWzQ==
X-Gm-Gg: AZFdTZeoEOtL3FlL58AnDtBaS+QGgrqGy41xn1LUeDmh4cOMyGiXjK0tSoIFko29s/B
	KOIr0degcUJiKPJCvZsOio9ML8fZQgzsAQiFRyr5dFO51k6sVC8cD07ljmQwXphpXXsfeePMXCc
	ZzVWhctP3ZRRqVOs2LFafkaH/UL75ONjNPOSrcCaFE+bUoHKgYJ54+yN7nVXlwGzqKSGmqP++O9
	yE3qb4ziY2K67Xxo4XD7OJ/YhCOy+TgkppziPcE+kyANeNbKlf4n+26r2Aq9RMztFKP8sYBwZE7
	XRFWAd7JiDiHX3WyL/fRGl2kbLOanYeQ5nLdMKLgOfiItCyBfgG+6WEnt0ZbIaI5Jd6CByipFsb
	EK2ARP0vqC0MVlE0dxhXjIKprFnCRtyAcxWQF1PEbwwBCCMlLrRS1et6JWscbsS6v/fUGuktTeN
	tda/6VCiLTVJmyPSA6jk4l2EHtDWVuIC5vWMCZEtmDRrZlQfYV/6pIA3GllXAp9wKEyGfLsJ5lR
	f97VHPDK1g2aE0cmJJ0gDmSrPu1T17TM6Vw/3Z/knOrSRsx1h5esJTGtLwNfhProSzljcXU5QwH
	jRqJKHdIgg==
X-Received: by 2002:a17:90b:53c6:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b946066cf7mr3177712a91.41.1797435295123;
        Wed, 16 Dec 2026 07:34:55 -0800 (PST)
Received: from [172.17.0.2] ([20.115.229.253])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e3cea7sm3423188a91.1.2026.12.16.07.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:34:54 -0800 (PST)
Message-ID: <6b22af9e.a20bb0e4.337a5e.0ab4@mx.google.com>
Date: Wed, 16 Dec 2026 07:34:54 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5090494740005202307=="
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
To: linux-bluetooth@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: RE: Bluetooth: btusb: Fix broken HFP over HCI data path for Intel 8087:0a2a
In-Reply-To: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5090494740005202307==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1244854/

---Test result---

Test Summary:
CheckPatch                    PASS      0.47 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       FAIL      0.18 seconds
SubjectPrefix                 PASS      0.05 seconds
BuildKernel                   PASS      23.96 seconds
CheckAllWarning               PASS      27.28 seconds
CheckSparse                   PASS      29.08 seconds
BuildKernel32                 PASS      24.12 seconds
CheckKernelLLVM               PASS      24.47 seconds
TestRunnerSetup               PASS      561.95 seconds
IncrementalBuild              PASS      23.11 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: btusb: Fix broken HFP over HCI data path for Intel 8087:0a2a

28: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1386

---
Regards,
Linux Bluetooth


--===============5090494740005202307==--
