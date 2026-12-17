Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551734;
	b=bxo9J/J9Zf5lr367zFZlDWmzDFNRztu7Cwj049klNz3xAltdeSMVNKLyMbzmOoE47oVs
	 t8KhAULjY5bBb13ugK4er26fnNoP0NQimfrSOV2j9OXWTCvOVc3CxpUgOkafi8V4AIHUd
	 uv56jwa61QlexXw0c5Ds5V3oClwDmQ+4HrAHGllksDlVDB3BaZPVtzEs6CghYiIynNMZm
	 seWrS4KTY2vR3Jdti6Py9KDK8TcuFBnc4BS6mptKuRNkC0IB9IeAPJr/5Dpuh9h3gqa2L
	 4TN4D13J0R624wckT8vOwpeOSYTzAavKWGLFxV1dXswcgv7hLjrA5QdcWa7IjV5kjyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=5gXKnA7cLGl77zQ6l591kmaQan9JIEa7BTLKe/rPfgk=;
	b=TzSSZzR/2qQ60Bsf3I1ioX+7WB6K17GZR5MBaD/DvT89sHJJUEV/mnJYQm2DNgFUAnm+
	 abWByZpwwuYu63mmBhBPMrhMFmcwjdhkbN4DRIth3/qGdUWC8QVjbHaieI2ojf8a8p5mG
	 lpTnnwotgYtqC0TxCbJ+tqXxfco1+neTR7nrjd7PbdigTbND7gzp94NlLfCHT69OB93F3
	 l4cxO2kPJkTrMaX6TlUYWU0FS/MJQZPn2AWfC/l/gzAl7r6lbyTewaMJ65ZVntCFXOsIX
	 brL1wIY1j+gkCwu2MHclAjzz/3OqKbJFnhStOOIdgNK8eBn+X7I6sGwL8U8b4/D4jkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJNT0LTS;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F28606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 23:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJNT0LTS
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so878783a91.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 15:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797551734; x=1798156534; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5gXKnA7cLGl77zQ6l591kmaQan9JIEa7BTLKe/rPfgk=;
        b=oJNT0LTS7/haoNBSkoFX8kI4sEwP7Cwz6SMvlB0XoeQic0Z04m4kkbTXhoooVqHI8Q
         OfNAGTAxU0c/giFnHZHIV9xwS+YsI/C39bJlNqBUV6H1ReKikJpcYb8S/DDpJMK9KQmE
         r6PufbWSrx8GtFEFpu7qPWY8W0fo2uvs6AIRh4TlR+pdZZ/c0aGjmJjHv5GXhE2s52Wd
         D1u/B7t1XOnY+XQn+g+Hkp40q6ME3h4INDIc+qnpVSpij4v5xAc1UO+facHBQ+Jf0P/V
         Gpu3hchWY7s+UI/ESF+XOdLo9E8NO6wnrf7MOOvKBtvwyxgq9UwLrzkwvGETyd9MeZS3
         QCTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551734; x=1798156534;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5gXKnA7cLGl77zQ6l591kmaQan9JIEa7BTLKe/rPfgk=;
        b=aPNEDV9vqgu3fNMsZmdiquoZeZexQMYj+sP6WHbVznHuZQSVcutgTjsa1Ai/1ouYIX
         73egfjJtahIgqlbwkwZc2Nd70NVCXgELbyG1gZMETaJwqXMM7HCFH9HQAFt5WezdYoLj
         unEfSuq9OAmAdJVUk8hFUklWpW2cHr5zL5K8RvFi8VmcJO6UG0ALLRI4cMyx6MZ9LZKx
         pgsPQjPL60kWHHvQzZBAqpyfByIaRlFtAdwa/DzgpaSkk7x0oycfYslgsVipK9VqX2dH
         CxcoDrYCuAL9Br4X3xUEsBopxwbR+OC4tGPWEy4yTkiBuflyAU256c4DR3Iu5vqgP5bD
         /6PA==
X-Gm-Message-State: AB4q+uGKbDXZ5Myh4WD0fsxHuKL+bH+UILyZ0LI5BULOI6moxNo24Jqj
	EQgCYnAQXvydvpLVctrP8b96jrRScbqSg2geYKuC2Q+qUxP+wJvuf20j8rK/Cw==
X-Gm-Gg: AZFdTZdtgVeMLGtHW3YJ6w/HFa8gNYUiUwrHjhsLENhJsJ+HKaIDAfVY3TT9deNQa1b
	1nE5o1rMRf8ZOuqQKXDAkz4bVo8PrEWoVn5XIyXTrjWHYhRpvS6kNeJHy5/A7Jhf8fHOzPudAr8
	2pzLU1kNWlT3TKtwps1y2/cxpUfNUL0e6QsrXj3j94nNCOlmfm7AD3Kzeu4Z91Mcm1kz2fa58PJ
	P4VkFv2uXlLKbMOsdy5IzadgHlREDvyZbT+v5Wd2ttSHllhO7FrV0rtGLi0uND/1hDqRsjStn0t
	G1417yzVoI1x6u81+YJJ3Xxpkp8Ir4Fw5bLAtxfvi1fSZKaeAhW9JwXqd7rH2V699w4NkezvZWR
	GV8pJLD0XDF80fGatiZjaE6j/8remwyTNpYT8mhGoSFYRqHDxLCgzGdDxAdMpmtILHSQMfi01Gm
	kjxAS5Wnxc9RvzL6z5LhAn4nomjLQ/j4Rl8sLpIbJBc86zE+pItqdx0iUxFwggEK8OTVyw94iyJ
	GZyNd4HtN/6vVplo4Qo6dsWqdyDnXLDsVsidG5bs+Bx+BTOmgiWbySCNQbMW0xA00s5jqUGfdk2
	oNHZuzyl8Dj2Rh2tr16M2x+D9GUut1ZbelFPRGZO5CYULaL2179w/dSlwCPa6BEZT2MXM8ul16B
	RJvRgVMA=
X-Received: by 2002:a17:90b:1d51:b0:3b9:4bc8:b1f4 with SMTP id 98e67ed59e1d1-3b9701fa1c2mr2924926a91.24.1797551733763;
        Thu, 17 Dec 2026 15:55:33 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-196.us-west-2.compute.amazonaws.com. [3.42.157.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm18080340a91.17.2026.12.17.15.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:55:33 -0800 (PST)
Message-ID: <6b247675.5c53bedf.294e72.caf8@mx.google.com>
Date: Thu, 17 Dec 2026 15:55:33 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4079182072636123848=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: Bluetooth: btintel_pcie: Add Bluetooth-initiated TOP silent reset
In-Reply-To: <20261217221659.1192561-2-luiz.dentz@gmail.com>
References: <20261217221659.1192561-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4079182072636123848==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247244/

---Test result---

Test Summary:
CheckPatch                    PASS      1.20 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.30 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      20.38 seconds
CheckAllWarning               PASS      23.46 seconds
CheckSparse                   PASS      24.49 seconds
BuildKernel32                 PASS      20.43 seconds
CheckKernelLLVM               PASS      20.90 seconds
TestRunnerSetup               PASS      483.58 seconds
IncrementalBuild              PASS      19.84 seconds



https://github.com/bluez/bluetooth-next/pull/1411

---
Regards,
Linux Bluetooth


--===============4079182072636123848==--
