Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488827;
	b=daPnTD/rl8mjIBab4C3p/LwCb73PlmTNbT+euYUOTnQ/xvcVsBVtpAzNVaS3S5vmdyA3
	 njw+O57ql4x3JWVc/nSABJ//Qf2lv8mwwDFN6iVCHHoISTp4vikwd1EpgaL88TBZ5WpoA
	 mFQSkffitFBdj2Wwi0eq+0pbte+3BRPsrSDWXZkdLBrw37+spKUcuRbHciu7Pqkes02iy
	 OHmJ1PuvCNBeShWJzRI2eagpuAQHQAtvNlVHNRHIKEyVmMybQqkpa9TYpxIFx1oJxn12P
	 iZOgbJUtw1xCEpcP6aTcfsfs2j3HzDkU+JKsnWq9ddDLprG+UTrrWJdZifSYQB4KIjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=+CqSed0OuxayAoFvWKcTU61xONtbqJegaojIlA49I6E=;
	b=DviOyI2iqQE6CPfLITPv31Qhr58H8elBTqXtgiu3tmTfMMVGUzJjynW+3LXR6/8UEttv
	 v/uMVQVibFWWVfaCliXhspPmR4OIykEdjOsEOQIGfpg2+6NOXxvW7I8u4dLrbtOG+06nW
	 m/MGHS+H2kHczb0vsPuKptJTbGLET/Benq8OTCfXMwAozAzP+oDvX4ehfoQ21pTI0/KaY
	 xUK6tcXs27Dx8xrdtUyumCOl1jX6lzPyPscb8+m3wL4dk76GmNZL3QNMv0MGJbuAqfEbD
	 Rfd9KernsExBvC31yIn9karILvMU8jrraN0txjRJ01A5ILo7td4hzxuglRq1yo1w+7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQcm2itB;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9577E606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 20:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9577E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQcm2itB
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1d854b2c2bbso569253c88.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 12:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798488825; x=1799093625; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+CqSed0OuxayAoFvWKcTU61xONtbqJegaojIlA49I6E=;
        b=TQcm2itBYnhuwevgIjNOV+mbLYiE3kuBidUKAVVI5d9Dgsl5XEAJ+lLfoUq9vrm540
         svkbza6fcVW4C2u7uLY77EH0xrsBi0Lxep0QsCRwWlo6pOJHXhUaZDkbHL3pIWYYpr+O
         mRZey+DIPo/YAWNDD5jafGGpKPrXmiG1c2LVxe3lQMYdI/3Aqk2r1dBXTr2aCSGR/F++
         uOfjNl9xxW7TSsPGukyOREsEoxnXhnmh+JGc+4jg5WptVY3/8cRbVRlEejgyeBL7L0pp
         O1M1ynksTPhWawvpLHKJyCibDp9eqf9bxzHK2MTtR0peDXuw+FNfW5wSMmcHZ7K0hB1W
         w1sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798488825; x=1799093625;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+CqSed0OuxayAoFvWKcTU61xONtbqJegaojIlA49I6E=;
        b=tR20QLJAo7K4ZJBtAaANjCdKnElhB+E+3riInSeZV+niXELvM30M7StiR/lw9el902
         JGHykyUgSNEk1c9TqkeAY1QHAgPllh1hswKx0oDDm/qaD0bCEZbYQLtNli3PYXGZOWAc
         fXsPtb2Ruyd4YZemII1YXP37ItL80Y8724D8bmg38rRbDsuSnaowTLPX4R3oelHNqFAh
         Ta+yDRMU6844vf4HdL4cIexrAJhFiSwkNHAE9LH6RVuyAkhZkVBUQdG3Wb5QMjHFoFUa
         DP7ru9uZF8UB3hllIKgbuub8n0oZ30YCI6C995PY24ism5GSiXP0Sp/cklle6xNjhDr6
         8d3A==
X-Gm-Message-State: AB4q+uF1M8IQXFo4Dt7xltLG+jAst8fzBZ5dVJgnEcmubOQiA+pbmpyY
	Fg5jmmb2WQm5eOrk0QwyDkvNZ54ivgj2z5h5fGdJk+l5fXB0Labg36Jb3lhGWr9B
X-Gm-Gg: AZFdTZfXiCwJRIZdq1qRHCtFtvFYeoHzj2LFk0bebAWR1HK8Xl3zmQnOYCv+4Q1NFN/
	StRspvupD7ZaPedpEwLBr8N88QBL62711yRVqJTUx+eMEWpr+eoH5fBQurZtu2hH20FAdnNNIi2
	2j/ZcbIUfkk04eP44QNfFJKunoxf0JnzCStuV5szZEHoLy7e+XwAWufuyQeKwskLQryGHAoTUqd
	LNck4aBGmP824zKVObwfFaX6qUiVhxaSd1PaAKHR8qY+vMmyHGNZE+JgDGlAuMBgUxDy1XzWd8G
	7sRwd4NVS9+sD2RedfCqThG0NKCRKofg2Q8eoxk4+m+Z7SRG4zY5CbEVvsImwTYSQw9EK9sInmi
	07WpBSTIqe3N2mOuobCHPMr2F/5qZijtDoEl/Mnn1/YN6x3GYvYZyPaVrTjAqg8N7vSqxCKtnXy
	gMu+oOVQ/Hz02pwWuGNdcwAhVb96SpgOMCbp+8+miBCbb7PDZkM2psT5qDfIwTABHoyi6MyE+lu
	obyDFKFIWeuhGU/0VcQZX24+qGa8rjdCbEA9RIwGlGyaYwCAgPfG0F9bcNSOAhu5sQpe6bQi0Gp
	MGX0sg==
X-Received: by 2002:a05:7023:c9e2:20b0:1c5:f60c:f87d with SMTP id a92af1059eb24-1c8b6996d15mr22754730c88.11.1798488825076;
        Mon, 28 Dec 2026 12:13:45 -0800 (PST)
Received: from [172.17.0.2] ([134.33.82.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm74418851c88.2.2026.12.28.12.13.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:13:44 -0800 (PST)
Message-ID: <6b32c2f8.7df6cd52.326fe4.8e45@mx.google.com>
Date: Mon, 28 Dec 2026 12:13:44 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7413322929251454222=="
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
To: linux-bluetooth@vger.kernel.org, congnt264@gmail.com
Subject: RE: Bluetooth: 6lowpan: Flush delete_netdev work on module exit
In-Reply-To: <20261228112034.4114365-1-congnt264@gmail.com>
References: <20261228112034.4114365-1-congnt264@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7413322929251454222==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1255274/

---Test result---

Test Summary:
CheckPatch                    PASS      0.57 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.24 seconds
SubjectPrefix                 PASS      0.08 seconds
BuildKernel                   PASS      23.37 seconds
CheckAllWarning               PASS      26.48 seconds
CheckSparse                   PASS      29.51 seconds
BuildKernel32                 PASS      24.25 seconds
CheckKernelLLVM               PASS      25.18 seconds
TestRunnerSetup               PASS      561.17 seconds
TestRunner_6lowpan-tester     PASS      6.74 seconds
IncrementalBuild              PASS      22.92 seconds



https://github.com/bluez/bluetooth-next/pull/1464

---
Regards,
Linux Bluetooth


--===============7413322929251454222==--
