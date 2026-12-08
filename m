Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749677;
	b=XD6eyOs0VZ50hl2Fp+VsE7sUIx4XHl8rBWFNG+jzmrVXguUEYqNYTrJbH2NERJbgo/xu
	 wLBuzG0osXaoMQyMuHjaBmELGNOqWt77btigt5gfePCOdD+lE+CEHAgladR5eFIFdouJA
	 PcfODE4uJ2Z78Ymi3iMPQW9DTwD2peeEpV+Iu6i3AqIbo0dit1kf7g/Ss0NMf+xoz4Z1t
	 zYonAaP7ywPKG6oDP//TU5H4KGAlVdOJF25gcANvnE+wu9ZpuvOBEWYH4FfwByt0hPYCi
	 mPqYhNBA1eRBZMpfshwHkL5cPzZl8mWQgD2IGUp/OrISTpxRzo5H/vD7J7iojlu+u4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=H8ZooVOz/BUqA1GGMKaBkOxT9U14aeVwNTEIckHk6ec=;
	b=JwspnUGvaR0dc8j3V+23kQlqwLUKppsym3U3a9DQxQneUyyoXSSSG4HztbQhojHlweLy
	 rQOQNEih0jXC6iI+464Y+demM/Iru0hmwmPeQD5uVfMiiSflVbd8httihWkq5wR1+qjxg
	 uPPa/HF0ulokfvQ8jnoO6ciyVFV8z1iUndA57InQoZX2kUA5xQZhgQi37wCUlX1Rl0WpK
	 4eEKqtlXeNQgaDRvexztZpxCACBHf2ogJkhnpqE/M9j0FMiNJAks19+aNsj57V155SU1P
	 HPj5aKyAj6hkr1gKh1gbSKxKWDc+dxoNA3GtlqmNsQNi5J8uuU3Nyk7kC8aFSrEyFDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCm4aDDd;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47FF606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 17:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A47FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCm4aDDd
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38747f42472so7425119eec.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 09:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749676; x=1797354476; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=H8ZooVOz/BUqA1GGMKaBkOxT9U14aeVwNTEIckHk6ec=;
        b=pCm4aDDdqHljdwyKL4bZQYhNFDqjJORk88wbjrE3gMDyteHzX2iT+2kPYG6l8hgpT1
         u5s39KTEzP9IplpCY9pcgyOzetdj5jfBVLrmTZ/WQ5oUohpIN/G2vNpqxKcssyk3ep5O
         EGS3QAl+NLqMYasQZTtPhS4vQVaF2W4RoLYF7ypBc/4rAbwB4YTfPGce0jRgNUNiHhm7
         fqcZJ2Cb1VKPjF/NMiXP5Cab2PpRiDL6WB4u8YupwutuGesAf9fbfyp487G3vWnAX4YR
         I0EhJMknYCkoHrJxGQ8bRCke0GFQxBnzHXJak/djfg8HFdyn9DNrZIOlCr1hW5sUQQ0q
         D/7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749676; x=1797354476;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H8ZooVOz/BUqA1GGMKaBkOxT9U14aeVwNTEIckHk6ec=;
        b=hDQfZdwt/g/8nY2H3uVgsja3wahoxRsyJIPdb6Hct1URp79Z3/DJYNK7OKo4UlEk6e
         vFRmfCHGHnF2hFxUFnTjHmCfgpGDsLciGlxwTsAWm7dgJer8c43x4jFJt2T4PplPJ2A4
         DzpyomSxKNWpYH4ZIgMaoUu+MyUx0oypL4+ytlYKBKUghDEDzyngaPP/lQjnBEhSdfpf
         S5r3RymBbsd4FSkD5CtgYXc0DaKTvRIdZYsWJBUeXUSgQBQi45157Xd+tzYnis8/LVMH
         G+YSvgzhqt9tFX2dreT4FASSXWLRPJY18uZW75JR/is+sSz/rDxprPebeqVGiA9ecKHO
         CKiQ==
X-Gm-Message-State: AB4q+uHG/cQTdoKOvIJU7hNn4qudf8u5OZZV0ee/KmRmSJWJk79WIH3V
	XWgH2AyE+vg6HfXfipuOh0EIXdeCVgs76tR5T6tHV1ECaDgatGWokvEmRgZToQ==
X-Gm-Gg: AZFdTZe7OA/CVg5yNYP0K02AJfcXBrN8f6YwVTPoIRbjL9x85HRcBXZM+Fm2DhyRom0
	nwptgpKmBrQ2SE1qAo38oCSmkBGkhly+vQHqOlMwADsv49b/x7pRPq6AhN8tzi4GsmGhm475dEl
	fEiSJRFJNu6bYk4ivjnB5AF9dxUz9Tsrap1sIsJmCeqOibNfBPZlBlSCUaV4s2weAdzKga1BRfs
	qs9Pp8G6t5IQg+Zbt9W4XpkZ2FOsRyI55Aq66c+9+rIRLr/8f8nG5JE2RCLZ8qjifd2zIu6JULj
	C67fSEMlFVW7aUrhOO1M64iFt17wqFh8tJJXEUPBY3K5xxPjurx0CoLk9CzYJxQgv9oN30gJcSx
	M0+2ETN/OUGuvcsN2pa/st+DwSfyAhyCs64ScDLfkRDB7jmF1sy3aZqI2aEIJn6Jy5QgBFQdLk0
	/ewaK9cFM3y3d8ijCLLkX5Gco1KsQs6XeIUxmgPTt2DmF7yACNBiwINfdDKkgOjIteRj+iJZHRR
	nhrRhJuXqb2Pac2CXBX7iWYNoF4OZrAnpoPxVk1A0z8X/D1FcDK8rsCkad166XT0IRk545Z9aBA
	Ofty7n4irQ==
X-Received: by 2002:a05:7300:6d2c:b0:386:b0ea:327d with SMTP id 5a478bee46e88-389bc22a2bfmr244919eec.5.1796749675702;
        Tue, 08 Dec 2026 09:07:55 -0800 (PST)
Received: from [172.17.0.2] ([172.185.39.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm88566627eec.18.2026.12.08.09.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:07:55 -0800 (PST)
Message-ID: <6b18396b.775eecd7.353aac.b793@mx.google.com>
Date: Tue, 08 Dec 2026 09:07:55 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2568441072173827820=="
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
To: linux-bluetooth@vger.kernel.org, dev@deq.rocks
Subject: RE: Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
In-Reply-To: <20261208114537.148960-2-dev@deq.rocks>
References: <20261208114537.148960-2-dev@deq.rocks>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2568441072173827820==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235584/

---Test result---

Test Summary:
CheckPatch                    PASS      1.77 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.67 seconds
SubjectPrefix                 PASS      0.18 seconds
BuildKernel                   PASS      33.03 seconds
CheckAllWarning               PASS      36.96 seconds
CheckSparse                   PASS      39.49 seconds
BuildKernel32                 PASS      33.33 seconds
CheckKernelLLVM               PASS      34.32 seconds
TestRunnerSetup               PASS      795.56 seconds
IncrementalBuild              PASS      34.43 seconds



https://github.com/bluez/bluetooth-next/pull/1316

---
Regards,
Linux Bluetooth


--===============2568441072173827820==--
