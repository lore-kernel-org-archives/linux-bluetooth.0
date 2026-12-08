Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708348;
	b=WzOx+Z4NeloyPgC/+FG2sa9w/qUXqGFb+CJRFtpVUgUj6ehrlN5lFMec1X2NP3yU7Sxq
	 BkQrKJlAfzL7YKwCroBBD96OrwisAc34wFGfFv1xPJ6zkqHwzkb2EOUFsaaf6cc90XO3C
	 XsB8tdqQxKYKohdqebheWwa6YMPomPrJNlDZPC2QPpIAHiidyQDnVX7AX4rQgWcDNUuw8
	 pxXwOOFESK8QozHGd1MRW1utb2CF+c78JepLxOUpfvovpyzZOfMi6B8rxrCL7EH5tfd5L
	 0O+nS+uH4tCi3j/sPLtR/t98GmYQrzdvoMLb13bvRu2fF6hVpkoKlhNDJGbjKMxM4OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=L3nEHcPGDMRJVrrynRwTJgsN4HmpjJjPg5MTJhoSZMw=;
	b=2a9I26HOTxwAQb7J5fdN32vfzMaYL/cx5XQeX1k8gtfTeq65HmLMLA1dXXDrvOiCMk3E
	 j15Pgv5j6s88cr4dZTJdSGyZLEvr52hXzpcNM48bAXpIW0R4J47Yu3L5XgWh4xTiyxquC
	 sKfJaQlplAEkfZx4U/obpbFvr9jZIqJxu7XRnzFBKQwxUE/Q+Ut3JODDvWJB7Dvz99Dvc
	 I7251C1pNQ5WJph0lJ6G7bLAb1FbEA9YST7shY0byFELJKV24JvuYzFvPN1Wkn8q06fCy
	 CQm1NlzFR8dYjt0M8Ubh2heaSnWybRUinwG7ud9gU3MNLEAwvgD1ls53i/Arns7YgCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKSa6lXP;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44C8606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 05:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKSa6lXP
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4a76f63b243so489041fac.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 21:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796708347; x=1797313147; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=L3nEHcPGDMRJVrrynRwTJgsN4HmpjJjPg5MTJhoSZMw=;
        b=HKSa6lXPqgIhD+eJpnsWvsvseUuyssuT1DAZhXEGooPWrHT7GixN9H3xKnhJ4VMmI1
         iWUM3EJSFQNk9+aH6GyUjIpvOn2OhOIFi2deBjBHthRzv/Hc8KGgNJbxK5whn7+raQnL
         +EE6Fiszodwtewg8pSvoaS6yEbzwxi1zTP/296jZngJYzFiUaphmyXNSFtwt6chwbkFA
         +7Z5SHg3StjCJqM9tZOb63xFY7YwYdq2rlH6K39V9FzTePHCcXOi3ULI7zcfzYbUQMrv
         mCaHfZM3n4x3dWReFdyUlwoRXXPihD7hz9+PVqKUY6rqTMf5aCvJwT8ciMWzvZVzvuXQ
         4bOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708347; x=1797313147;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L3nEHcPGDMRJVrrynRwTJgsN4HmpjJjPg5MTJhoSZMw=;
        b=CMz+ZFxVlfd5hceKUl+DyoGiGgtCGGdy0IYYkXzU31Dwe2obcF1cOWEXx7aoE/Z8k/
         I/gcquxOJDoPewO5CD185jKZOVMIEY9o1WpEAbar7ygQBK4lRLTboajSS1KahEnKGJgp
         rz1b5TLs73PMwwSTX54HD4AyTpRUuC4V8p0AGNqR8hGRhj9cmTCKpIDzXjvHDEOdKvWi
         xo0I4yR2GRT1OyGSugxTP7QlXfimKnFyfRQM27qpQGlBLKP+3zWmzzIg+1Ne3GiwRUss
         vNAYYhcGxLCrt38U2unqQ4/2Nl4Wk+E2rdD7Y01dTt9628NFh6Mot3tDFlpla3EA1PCJ
         VT7g==
X-Gm-Message-State: APuU4Z+w0e1nwpM0DQL5H1YQ0aVTsuf3BSlgeZRYocbb66OlYcwDFRTJ
	G63RCQ/M2jsjfEAjsh20xkk5yKentsyCbMCvP7jNA82Srpisowd4Oxfrn6sj/g==
X-Gm-Gg: AZFdTZdlT+XX9p3Rav4tiG/VEPTDCMTjd5cMkIXfMG45THFK+iAFqufOv9EGiMXCEqa
	vz+mQ+IPa8X2Dx1y2yMHbZkaL9oGDh2yf7cBe6Ok8V+ugZB8yGLYkFL1dFGz7prv1Tj+n1MFUyy
	nGilVjNyT2DiKek8TmKOaBwizeD+STkuJBr8K6+G1mg39ckzid1tcHFu9JAWKSwkfR0CF8vv/FF
	rxK1tiMCr/2yngJjgs2pQU2q9+4pa118hT69B751xJ8b5uCnC3OvWSOG/hG7cXB8dMlY7BqcABo
	zRBAKmdVRihI2T9qndOWPgDVTn8XW2S7kaYoiNDSf7JC5A6AkH1yC7kX+G6NU8pZxxqlbMlvQZR
	OROEnAPMRdgtuFAoWEIlwPenSubrtO5G+TUYQ82WDcUIzLU5uvBJ4awPHmItMZYcQPQGbE1AiTC
	MjAEqLONPj3inmdVfjSE3B4EObS95svlS3Yslcn24BZv7z7BUnIBKzt8w274MFErT3ZjcFhMoII
	KbZpMYi5mrmsIRHLzt6iEe8W2GAn3jtx0e1zNvfyFMd1R2hpUdc0NaZrlL5xVppdMZrE7FHS8pp
	I6pn3IAI
X-Received: by 2002:a05:6820:2206:b0:71a:d6ae:502f with SMTP id 006d021491bc7-71c1aef3cddmr1164613eaf.40.1796708346801;
        Mon, 07 Dec 2026 21:39:06 -0800 (PST)
Received: from [172.17.0.2] ([40.124.29.224])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ce888sm11680428eaf.4.2026.12.07.21.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 21:39:06 -0800 (PST)
Message-ID: <6b1797fa.c09ca8f0.1ce2d5.6328@mx.google.com>
Date: Mon, 07 Dec 2026 21:39:06 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7048773896605488549=="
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
To: linux-bluetooth@vger.kernel.org, axboe@kernel.dk
Subject: RE: tty: support IOCB_NOWAIT for reads and writes
In-Reply-To: <20261207-nowait-tty-v1-1-ecbf614149f9@kernel.dk>
References: <20261207-nowait-tty-v1-1-ecbf614149f9@kernel.dk>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7048773896605488549==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1234983/

---Test result---

Test Summary:
CheckPatch                    PASS      4.20 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.51 seconds
SubjectPrefix                 FAIL      0.18 seconds
BuildKernel                   PASS      19.65 seconds
CheckAllWarning               PASS      22.05 seconds
CheckSparse                   PASS      24.97 seconds
BuildKernel32                 PASS      21.23 seconds
CheckKernelLLVM               PASS      23.29 seconds
TestRunnerSetup               PASS      453.58 seconds
TestRunner_l2cap-tester       PASS      14.91 seconds
TestRunner_iso-tester         PASS      10.79 seconds
TestRunner_bnep-tester        PASS      2.82 seconds
TestRunner_mgmt-tester        PASS      83.48 seconds
TestRunner_rfcomm-tester      PASS      4.07 seconds
TestRunner_sco-tester         PASS      5.03 seconds
TestRunner_ioctl-tester       PASS      4.17 seconds
TestRunner_mesh-tester        PASS      4.05 seconds
TestRunner_smp-tester         PASS      4.02 seconds
TestRunner_userchan-tester    PASS      2.87 seconds
TestRunner_6lowpan-tester     PASS      3.97 seconds
IncrementalBuild              PASS      21.27 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1308

---
Regards,
Linux Bluetooth


--===============7048773896605488549==--
