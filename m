Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319866;
	b=Oo6IJn+HrSo2iJwmPkCV1XmZD/Rm3lVjBCsEw5TLUoXLkHXkoujtBDMWPmkVmOnGGaH4
	 ZdBt5vN37JZiv1vOMsmwD24jYyyQPO9BFSVwWOarAj8jUBLEXly+jjdflZrosoxsLwN+S
	 quQQZBBESTpuRHdIlvQCO+1GURrnUT0tXh6oEQ9CFuWxlmOfLk7lMjxmb3O2/DlBbZa9+
	 OTY6rqwzVHDULV+OD9o+JN3ERHzcD9xKqAWI1099RrvovFC6M6PPv2iGTV2tDHToa/m/y
	 ZoeqdZp8ywH6XsSBnGntGeebLCEcexklv4MHqtGeH39MaLZ4afHyqhBRpWAgcDp89EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=SvOtbGtpl5XcRyU18Fw/KGacbOtqRNGbzNWvwe2sA9Q=;
	b=ZVQPUwZyEBjMS96Jcw5sdClAbrKiH6S0+kwWaHq2YtjNOKr+5l4MGCnkF0m8CXkA7F1S
	 BFZNs3BEKoLbcHgFbudNuCzSSRJyTdDg7Tjh/JP+5Xogn3ArTOpbljMvedZdAyFGxJSoZ
	 GVBFj0vU72Of/uQxpyrSNpPcGg3JnBQYEaEXNMN2mNKb72AKkMtWfXy0v9lJa0Zk4kiR0
	 cp5Eg3clRq51Q0VsEeNydZEalUajtNz17m1RS4lzfGtlsgn+bYAdzRB2x7xNIX+zewqgd
	 y4v9CVcAohCbqG9V5biu3PapBOaETnvRr1oXr3v32y+MEhqlBi7NyZCHHsiOggAKxuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DB3E977L;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822EB606A330
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 17:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 822EB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DB3E977L
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-85ac281604dso75218a34.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 09:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319865; x=1796924665; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SvOtbGtpl5XcRyU18Fw/KGacbOtqRNGbzNWvwe2sA9Q=;
        b=DB3E977L1PilBQJLTo2tbeA5dqYCcHVUzeB2CLolAnniE2u25iFcnAkePzstNjwzgA
         Z7z5t5VbcUWAZxGzlZAeh+Z54p+ffgsihhw+cl+uGzLqzPjykyGOsr1FCv4131zdJBgY
         73uPvShOTHA8WdpyxQVd8SViGIzc/9g7EDqoNKd/YfmEYyqTShF7o0fwDt08NDLMF4Gc
         UcWnu45BrTWuNTJ9Tq0W/DrdufxuEAgb8sfxEjZYM7YScxw8muW409aE8xFxRVxc8D4M
         N8a3UdYymI5m19tYHI7VJlIOMjRYe9og9Hj8tTVXE/DTucPrMe/fpTAyyjTfBs+EhrPG
         BmcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319865; x=1796924665;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SvOtbGtpl5XcRyU18Fw/KGacbOtqRNGbzNWvwe2sA9Q=;
        b=T7pwZKcjeFKtXDy2e10HGikN1580+QjSdvRG0CuVpGeGFjDxZVF3hoWTTQYj0UG4IX
         k8ZBE3dfRpsiS0g0SEYQOy/uCG33msPeY8DwnuRnl3c+rDdBrMDeuk9+4lLEmHsJJ4oM
         WOuxLFtQGqLWoKFUDL6Y+X5w6NM18ak//VrIRPfUinfjgn9fghMifSoouGYechwmXut5
         Cb0xx5U6rvbmdumBaibzGJmNRz1vJf+FkeFkGAy8CBBWh9vdO/u0M0P8BvY2aVtNYSg5
         +uxExJWQt8bdeWizvJKXNB6sHy7v/mMLCGKzxSb7e2JP4zK8tnWCbtGXmEoPOwtwFIzr
         +sug==
X-Gm-Message-State: APuU4Z/xA9OTnCnUD4c1kwzY/VadeURCTRVDKnzp+AaQ3OPDZvxB8VWv
	1wLEkJ9iOcEGi/lMeNVpxQHD7S4FRnYl19CNFf4AjcnfpWXVqe0+/NE2PoCfxA==
X-Gm-Gg: AZFdTZcPzf9d10wuRGxVq70np7oLOMRpFg3qaoFSs0p4CB3gEbRRLUSecyU/ZxfVYcr
	MAyaFmaccOiWmNLtGKIdlYfzf8UtfrnkVKvXQsj/AGn59Oc3L9cRtlT8Lfv5iCNNm/08vWdO1VA
	I3Q2SKyHcX6OTHe9mnPm3ZqoYSxk3Zr2wbKGQeuI0c5+eE7Su+YIbAkHTnIHbqnKZts499lYaqZ
	m1pc0mvRmBJprxSF/MvKbZJkIFT780bUMDuUtFSku/aAZDT6J22Y41u37RtjbzkCIdLwlQwOyYy
	8kM9WPHrzfYg0ixqDg8YMUbrDtzWwRtPkMNiYrQg4tq7GC+DgkPuy+8Jfhf+uHk7tJ0ufWEgXIm
	daxBvNUJcG74eZKCzvnOdDqQhUXlvRUWM3c857rFqXZrVkRyPqTiDkhOKOgVSpR78MmjjPe0igj
	QMpaEr61rCdy7m+Z7Hwm7peBN7iJ7OKlkoULK7Blx2QuBf8UEo16ug9ErUokFW2grqrlEKKr54S
	u9QLP2U0SSKU1VchuOXV/G9RBwZyy2hYXScLqMgbGQjoid0qVtKBfiUSD6CqZc=
X-Received: by 2002:a05:6830:a19b:10b0:863:acd7:a725 with SMTP id 46e09a7af769-863acd7aecemr11410353a34.6.1796319865390;
        Thu, 03 Dec 2026 09:44:25 -0800 (PST)
Received: from [172.17.0.2] ([40.84.171.225])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86392f8d28dsm17084166a34.12.2026.12.03.09.44.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:44:25 -0800 (PST)
Message-ID: <6b11aa79.30b8f892.313c2c.d87d@mx.google.com>
Date: Thu, 03 Dec 2026 09:44:25 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3013024387750506097=="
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
Subject: RE: tools/test-runner: Add arm64 support with QEMU
In-Reply-To: <20261203-tr_arm64-v3-1-8677b013899a@oss.qualcomm.com>
References: <20261203-tr_arm64-v3-1-8677b013899a@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3013024387750506097==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1230566/

---Test result---

Test Summary:
CheckPatch                    PASS      2.04 seconds
GitLint                       FAIL      1.48 seconds
BuildEll                      PASS      13.76 seconds
BluezMake                     PASS      177.46 seconds
MakeCheck                     PASS      12.99 seconds
MakeDistcheck                 PASS      102.44 seconds
CheckValgrind                 PASS      241.22 seconds
CheckSmatch                   PASS      187.52 seconds
bluezmakeextell               PASS      64.03 seconds
TestFunctional                PASS      905.58 seconds
IncrementalBuild              PASS      195.15 seconds
ScanBuild                     PASS      605.38 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[bluez,v3,3/6] doc/test-runner: s/CONFIG_BT_HCIBTINTEL_PCIE/CONFIG_BT_INTEL_PCIE/

1: T1 Title exceeds max length (81>80): "[bluez,v3,3/6] doc/test-runner: s/CONFIG_BT_HCIBTINTEL_PCIE/CONFIG_BT_INTEL_PCIE/"


https://github.com/bluez/bluez/pull/2970

---
Regards,
Linux Bluetooth


--===============3013024387750506097==--
