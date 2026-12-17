Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551620;
	b=AiWEWaj2VxaEvisnNMFFmum7TBGXBSV3jLNyF1Tn5zzBgsVS88RSswiT7juyc8g1cWRj
	 dgf0OkVRLNhSsaO6jQTKdvcBDXWJT6vF+N74UaR3jOZ04PPRmu/L4VJyW7acP44FR/bLU
	 ZpxGmmOHgiu1/m159w3ZLgSJB0GOxkgSQZR6LfpLd+kKimnfHeG5zbcZUCKcOijM3ujPe
	 EgwCVad49fPca0gwwaJv86GCOQkEj2w4Eah12/E25M2bv6CyD2aqkVf28VY//teNr/mJE
	 mzjVnHl+RmXAIVLiN6az+WwEgQ3wVjr9WQRFXSsNH91DrCvEvWpEZ1ClN+wQmXIlgfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=FT/n6pLnbczYdosexr6PvvLqxQc3ACkHiiH8n2F1p1g=;
	b=hpdVP6zH3RNMB0aGtffEhEhNeb+38B02sIdVFM7tLx5No55kXoV/S3n7CDI05cPlKzVk
	 zdld7GXVaFOOOe1+tWGO5HltT7hFbV6cPnFaANw6DptKvZfsLv8A/K5KbqLgIUc2AvM+u
	 JRe1b6vQlT4Mlm8saFPR+RR6sgNrr4rHQ7T7g54J6eGWcEkZr+wxfKgu3kjaLGtLHAvWe
	 CygfnnuKUrBr+UD+j3ltAb80F+xO3dZsYnRk+uHyEfOfC5ZaM5ZTD/AhOn78c7fdDjEb5
	 mQ+h66LvVV7htF/KoZusX/A9QrFrMngxdPxoEpqT8butXO83ctT/kcAmoPVVcCMh+iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O3zJ7fKv;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3982E606A6AD
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 23:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3982E606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O3zJ7fKv
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-721abbc688fso535454eaf.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 15:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797551619; x=1798156419; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FT/n6pLnbczYdosexr6PvvLqxQc3ACkHiiH8n2F1p1g=;
        b=O3zJ7fKvOfqxk5FFj+ftgJdWljX4vTqZFlXrytwOtsvWpwxdWEy+m9ORM1qWVin0vA
         W2DWyHFaCvC+wPHIUPO1kcXCqNq8EuebdgOYoq7Gg6jnFoHAsO53YP2OFdfMvLGgN+ux
         3iGjU+WvQ+r9UKsxotTlaNvx2KTJO732RvstV+6FCVxL5W2W2fF/lzgqDWYlPtAe/j+z
         eHGZ9FEB+NZ8IEoaCGJy5zW+QlxwynDOr2u4iGDuwLb3lVx4+dBKaWTpP0I/KWmGFy3z
         dOOH3pdps1cQFjauttaOXQCW7ehbh8glFrxIX2vbk5Qlii5LXUVTCrLczRH+yNdohx0B
         6hHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551619; x=1798156419;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FT/n6pLnbczYdosexr6PvvLqxQc3ACkHiiH8n2F1p1g=;
        b=kbiRJovycy7PVG2CfgB7d1XYLUwjeEPomDPmybXIIVsxcn01yx7cQ+TSGe2vMxMbfd
         u7ugaKIFPWlD6sJLMvS6I7GTM5nPusA1/y7uHlNxqv/rkw4bR/UR1wyCwRNRbnCr7fNn
         EBhD7QUODTNPXYVZN6adSr6H7/ugIV/IHa73IvPusd99j1EyuE+Jb7pTY/HVhfoaFoUF
         YcMHo+VeY3vfJVp6kjFJ9coQUwl6GMqo11YjyQZN7M7GV+1+3uF1DkSJNoJRMwBAJ/jq
         uTIArmipvSdlGHPoU+g4z8wJsBTD/tG33hXCYoYTdtPipimn748jWpzAy6HLD5cALRZm
         3onQ==
X-Gm-Message-State: AB4q+uF0Kbw2UXATmztWb33ajYJuWC0VMDsz8ofBNmP/pg9JB7qhCvxS
	1WtiLE5h2RZyzGAF+QAKbtP+kvyK7e9E/MGwVyrMZQRv0EVgxzdE9AGBBL7b3Q==
X-Gm-Gg: AZFdTZdGrMap5yOPt2qLYHG2KYTYFJypWP+kqxZQWbU9JQHW3iWyPi0WiGzQNMjsIrU
	iFd24L8s3T19EABoaPSnB5Jl4iL/xSjUTIIb1iYA71eVmgaGTl4j1eQ5Y5BBiFKGYRkLsUJ6I4q
	wJXSzf8T+H0j7JgdPKHh8zck2qnjLoJHU8ECX50pQ7dtO8Sm/cDrhgP9ibmknVN8hOnx+QzZT6y
	d0yWKbq/Wa2/vmQoQQnASdspo4bkAQm9+n2w9yftS9ET7zNvCNVefYHGaQxSGTC+/DR1i/4c4q+
	IYPs7cVpDibB9qMT4Yqx19Wrdo6DrttPVBxrs39Ta58ip7GCMLeBWGhOGgKV/CGiXeJuTZhpro9
	wnkm1w9R2oL2Zw24ryTRbb6kctLl6gcMn9VSQQ0lG+jtlEXp1S7tZiIeQLYPEjXeL6E7Suttr9/
	+NMbVFbnFqFm0g4HPmCk3sgmg6IyL3rZMYcLrKIjiVf/YkJu5HFD1UP16Jwb7wnjalKCkIdYPku
	v4nbI6xEUDOh9NvfJ1+q4FuXsHVMCs3yL0+EhiDyyoZ0WYe2ncUsyg6t+YV4hjJjMRDWPJEekgg
	noBuHyJy9rM5VYbzgfE+jM4tun1/yKc=
X-Received: by 2002:a4a:da0c:0:b0:727:f320:210f with SMTP id 006d021491bc7-727f320275bmr1467719eaf.21.1797551619127;
        Thu, 17 Dec 2026 15:53:39 -0800 (PST)
Received: from [172.17.0.2] ([52.242.219.179])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86630338082sm3059510a34.8.2026.12.17.15.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:53:38 -0800 (PST)
Message-ID: <6b247602.7a7c3330.19ef67.63fc@mx.google.com>
Date: Thu, 17 Dec 2026 15:53:38 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5037618279884049836=="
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
To: linux-bluetooth@vger.kernel.org, gocoelho@gmail.com
Subject: RE: Bluetooth: btusb: Don't use LE Coded PHY on Barrot 33fa:0010
In-Reply-To: <20261217210957.1804194-1-gocoelho@gmail.com>
References: <20261217210957.1804194-1-gocoelho@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5037618279884049836==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247207/

---Test result---

Test Summary:
CheckPatch                    PASS      0.54 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.25 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      20.37 seconds
CheckAllWarning               PASS      23.87 seconds
CheckSparse                   PASS      25.25 seconds
BuildKernel32                 PASS      21.42 seconds
CheckKernelLLVM               PASS      21.44 seconds
TestRunnerSetup               PASS      457.67 seconds
IncrementalBuild              PASS      18.07 seconds



https://github.com/bluez/bluetooth-next/pull/1410

---
Regards,
Linux Bluetooth


--===============5037618279884049836==--
