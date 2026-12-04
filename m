Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349857;
	b=HhF4+0IbxXg3l0n19rFCMr2fmO/xvEghKmdZq1w1uhlpu3+xp9H60bBHZJe2punrIaJN
	 nWnwzOLbag3Jr+pvnW4HkIZuJ1bk5Nx2WZmBmmBdG5KXY0tfe3FJkJvNLpz8mfh7+8u0W
	 jVKjs9qeNhwXTxmPPWr/PJPBnuVAjDtjXUW28npP4Eqj2e3qfZhfT5HKcSagaQ89n6k8M
	 iPl0VG8kipQdpbWkTILqE26XUlRAZqrsT/ytNin9pozAOvQBuhSMuhsQzS4IPIJ/ECsXn
	 qHn2q2MHW8YsdVtZTAT3BREJp8a1cZqPb7UcqjgJ1xz953genX99cZxybY6JujIU9OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=8Mz6cC6CRaLWTZ7ZfnZfzndUVd8CLEgsrhGUZALkjcE=;
	b=HIdHGegrIbu43Bxm1s7ymJZWKJFIsIrG5cJ7qorUBHQx7MKj3rMlIlMYrFnuDjs5GOZF
	 bznWc/M/ws7Jfp0/69amGVeJ+dcezafRh62FwCf9K1xwgde1oqz8UQkvXhbLSHRwBDgoO
	 RbdMKQplr7gUej3AQmmfL7QNv7R5MGB8p5hBGj8oQ/UmUf/7LeoA+7q/FkFj8bajN9eaQ
	 EMye3W7sYTE1z7wrHPFTez85QLuLJC/tu5dVQ0JuDqiZXcTB394JjxDUBJnApayToAQmw
	 IjvfFvHgabdeRzOhd65410hrLbRyzvitqE/e4ghe/gwVFZa/rrynM3LVV8OCG87rfrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6SIdYZ3;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D808F606A32C
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 02:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D808F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6SIdYZ3
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38747f42472so706532eec.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 18:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796349856; x=1796954656; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8Mz6cC6CRaLWTZ7ZfnZfzndUVd8CLEgsrhGUZALkjcE=;
        b=d6SIdYZ3bYYU4aH27S9ljG2Xyl5B+bvCn05ncmn7F4QSsGbWBMJ4qhSdbl8KOFJzzQ
         HcqiGg2wGjlQphBI3AP9BUPNhBfRAkgKNALUhEl/oK1A8fq2H8nzkV8Nf68bicMvvS0P
         RoZAzDJZYccfI6KPuoj0/3EOUmZQdVqjnieEb601fXGUMCK+bozrAORQo9C3Zq6gzZN2
         hoOSPV1bKH8Lse+BKxJOV1zykxOmpJvB3tdYQ88ATR4FuJcdVg13E31aDbVfCcS30+4B
         uo4C/HAi4oZwwfk9C+jZCAPti9sfpIwFl1XcrqJEitKkdyc0+rbXvq106gDVAXjidn11
         o9Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349856; x=1796954656;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8Mz6cC6CRaLWTZ7ZfnZfzndUVd8CLEgsrhGUZALkjcE=;
        b=ANKev1P1XlZy1Y1krsN9XC00ovu73Dgxe5dL3caWpc90GqoFpcHdOPMfUGXQ6oI/0P
         lKaUI5p7ynnQ7cPCiISHaO6hzhbS3JBfLfY+nnqw78JRHRKiO8ZwnRghUiQlr3y6h5JH
         oOCJbe54lTXI7yaebk2NxRxJHNyRddgjoF+LPFtj95JPZjSUMYCzz+7KLkwWvyUR9vk0
         CKR8EKdNX/EU2Y1wZmtPrhcAzLVEK7zQ8yuCOpdAjoM58UIf91ctXxM0mTQqpGQ1SHHf
         qCdnPx+qaPfZi8nmmmzwy9ozsxl2I8ZSY78b3w3/S9JQbMsZLtp3MY1klAfahO2nIU/X
         GPCA==
X-Gm-Message-State: APuU4Z+3j2/lvO/PFgQDfHDy242oS7LVAg23L7lKOcz0e2MmFw3hfcEo
	MboABZ74RwrBps6ztbbD9nlCdHY9oPKNAlBkvedk0qKOcny5k4MFiLNvUUlEwKmO
X-Gm-Gg: AZFdTZePc5eSO3hnCAhT2MYX0N0h7hW/a9Y6f0Vj4/DlE9GZt5h5BI+OxI6BUv5cYQY
	pjAeSPHMnhusGbpvuj1Jhae5/v6n8EUkuil3tMKZ4qrFq7t6nPrP7SRojWakcLJEXdfJosh+O8P
	+ni/PopVe1XPj8SKS2QOBEz4HE2LGGObRZFDipg9qw/ZkZjdYYZNSdIYkRRgWxtPXzL9aj34q1V
	gvpPqQAQf7gC6wtIh9Itd1nrItSY+M+d/d+xJVkIXYqZD6juQpF71ezsk7KnDxSVZ2DOTGuC5DX
	Bax6DXWH8I9AX/jKDm8fYjd6OtcD71aFWwx6eeoqJEv+Kq9ZkPRuAxmkcJ8VcSQqUJtwRizzOiU
	JunqTQto3lx+dQvHXdHfdrV7XBm6/D3q5L/Zy82F+i7bYGdGHFR0wCpgYGzDzgiv5TmhHcc2qD1
	CjPNq2GcZZ7FSEJCWCcwrYMq+wpTl+Cpz6lzyVpCyYLFCcACLOlpdH6lCqGqeN2YM8qB4GmXlGz
	wBJ9sVySX+59WDHSdpNAd8KJC+leXoTflvKETKwXyl8H1fH79QHgm3Zz4416A==
X-Received: by 2002:a05:693c:62d2:b0:387:1643:3897 with SMTP id 5a478bee46e88-38752189161mr559591eec.21.1796349855852;
        Thu, 03 Dec 2026 18:04:15 -0800 (PST)
Received: from [172.17.0.2] ([134.33.78.151])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm1776921eec.12.2026.12.03.18.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:04:15 -0800 (PST)
Message-ID: <6b121f9f.c4efa647.2b7840.5ac9@mx.google.com>
Date: Thu, 03 Dec 2026 18:04:15 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1032278891575153001=="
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
To: linux-bluetooth@vger.kernel.org, shindeswapnil028@gmail.com
Subject: RE: [bluetooth-next,v3] Bluetooth: btusb: Fix RTL8723DE warm reboot
In-Reply-To: <20261203053310.7542-1-shindeswapnil028@gmail.com>
References: <20261203053310.7542-1-shindeswapnil028@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1032278891575153001==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1230190/

---Test result---

Test Summary:
CheckPatch                    PASS      0.46 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       PASS      0.20 seconds
SubjectPrefix                 PASS      0.07 seconds
BuildKernel                   PASS      17.48 seconds
CheckAllWarning               PASS      20.13 seconds
CheckSparse                   PASS      21.75 seconds
BuildKernel32                 PASS      17.54 seconds
CheckKernelLLVM               PASS      18.01 seconds
TestRunnerSetup               PASS      402.92 seconds
IncrementalBuild              PASS      16.50 seconds



https://github.com/bluez/bluetooth-next/pull/1278

---
Regards,
Linux Bluetooth


--===============1032278891575153001==--
