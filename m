Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796081963;
	b=28EjbwmerxuxDtpzvYfC8tys1GQJ4jdl5jEsum9btE3+KMd2fQbHZBm2/dPuaJNdXJmM
	 GucN3PCWqkn60EIbQrF2Z5LR4oIjlp18NBRyG8IYlGYgw6Uwg86RgI1MsWIIb4a4+osyL
	 FZqLdXZl+6lGX4tvsLMRmWinLMpW+rCIsLkO3YS+EMXuE/9+CNjQ9/6S8GnFElMpbrKfB
	 +FiZlGGSO+PVkazPhuqJIqTP6UParfXGy7w+7XBU7OCIuM1IdIYbKcW1Eo2pimXP4JmXF
	 X3KS/UzIBdr8XqoDM9rZxr+phuxRz8NjTyOkLB9M6hBqgcrEMGBhniNGBRpE2F0ZdKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=FD3DNO9d7+07QREQduXPCVMNAiOpjDwjj4SkFEdzhVg=;
	b=w8f9gzUIe3W76X5ybAuudIffWunpqlQefafZrSsiYM8DUmbZPcMDs1UrxDHBf6K19wKS
	 XaIijhcIPfaqZWlQUMN7zh9EfRjxvIhgR7E1TaRPYpb7FAg8unLs0W0egD4caH7gnF1g/
	 dGDA+2MTzd4SlgC2oMyDBPGoi+KadRzsDParMI6LzWqhkPtZeRTKNeixZiWp9BqETiZFL
	 Km3fy4SQhzk63bPZxydgcinoa0MPAT2AGrz5SUIqeHQXMmJm6IWa8KoP0KVotPV5x2Maf
	 xV1LnRWbZnKeO6et8QCexXN6U8qwZfHTR6efLoORaK8BIobmPGsg6zjaEHRA5VWf7mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grusCAY9;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF38606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 23:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grusCAY9
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1482667a91.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 15:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796081962; x=1796686762; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FD3DNO9d7+07QREQduXPCVMNAiOpjDwjj4SkFEdzhVg=;
        b=grusCAY9ZOZF6v5QISl2oeq9MF696lG0WPN0kP/wQLGPSoj+IHmaLK3QfXOsY1tyVt
         k3YNVncY3/S+ZFhjsAT6g58qa+cJlXWdAqvv/ZWDgPHdgTbP5Bt4NA4dCV+U28l0iGLL
         yfX0AOed2/ZkiGGix/vkbqMbLoECiFUjyzdKyAOPQP1ronTUcSJ1yROdgW1Z4slzWjbQ
         k7i97RfHPBQ2EwQ5F65astlEE9NHRxYiSOIzPKic2kbh3Sa0mA3VBWKeNmpvV1gMo1b5
         +ehTK0W4PQ3bKvUTbLemHKIDosjf0GWaozBYmWUevzQojiWl09iN8NYdq1jKJTmMiEa9
         U8aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796081962; x=1796686762;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FD3DNO9d7+07QREQduXPCVMNAiOpjDwjj4SkFEdzhVg=;
        b=FDnrWQ3z+NXKNgrMQ3BDglG4zd7p7T6Ib1YTHEW2lYjsIhTx6MYSP/J7E7x6MTsYr7
         Q4Ow/nXzfDDf5ibv0z1nlbqxU5J3S+HE9/PdVvC2H+QrYTVQtLflhKYr3A55BYi+2K9l
         zyuQ4QwejKCaKTj92CnShJHFOraKpC5x2kFIyTZ/dHUQUvdSiupFagI0AMIddQ+blOxg
         e6FqR4TtpXiK5HsHSkHqBeXC7b/MuhQBCet/1qWB7b8GaNyRjLk1N8oXF6gzNyh87OlX
         TNWLV3Ie56Zbf70L2QgqrEsEhVldXOZZ296a/AhYju0GQhM1GuUOxB9uZ46P1f4PILxD
         bJBQ==
X-Gm-Message-State: APuU4Z8GukF7FI2AlluDxLalA3fN4riX9QRyFV3Jiem7TaMATpi2jWha
	VQItz60AKGSlc1A7L8ZXEZgdUhZf3NvnVmoMCuqfmz1+66vPYs7tBK+a/XrkRA==
X-Gm-Gg: AZFdTZe7oI0BIqNkrNfMhuilILIyp+MzuycgacnuQ0iwzgplPfABgSbrtVLZH9JxSNh
	S74e83A2tXOQvejsdFTJj9O5Wyy0XyikE8UMO5lN2bHIeYWBLFcZeRRAPnuylCiVVZGfOU9C0II
	I7EglTYpzJ8MYiI4ChQkJdSbjToLodNiY0tvu3Uls3eZLMaXThHXkRNh+0ssdbLTNFmL8RWgbZC
	P7uGuPHnFOHtirSzMFK+dwzDhilDeooOnfWYpx4lpnvPQOwb0Batnz0tZjZtjARda+63dyp+VLL
	XZ0IcWzM1bmlHyQtRNoPgk7LFfWiOH8iKnRnopMImyCXth8FlC9BzU6d+jEcDCFbaEa8RnuBn4B
	jDr07rwc+N9ENThEJ+/HMD2MD7W6IS5Xl1tYk6UERinzno89YrSHIYMWjJ/lbsKZ4qd+q05rOuU
	EhZZ0o0xwBJp1D8z6vnXI1bt1zMwYrCoKv0/cOmm8LRDn30wwUlQy2DobCjNhzCk5yqA5mG1TJ0
	CbOTnGVHiuEsKrE5uwm0xkfVZGlV/M+g5dTGJIQlY2130Cce/AbRBYyR/QFTUbF
X-Received: by 2002:a17:90b:2f8f:b0:3ac:9d14:feb2 with SMTP id 98e67ed59e1d1-3b41c933eefmr34447600a91.35.1796081962058;
        Mon, 30 Nov 2026 15:39:22 -0800 (PST)
Received: from [172.17.0.2] ([52.230.180.180])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm12071948a91.12.2026.11.30.15.39.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:39:21 -0800 (PST)
Message-ID: <6b0e0929.ac0f9e63.2fea5.e5c1@mx.google.com>
Date: Mon, 30 Nov 2026 15:39:21 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2523550066164741234=="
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
To: linux-bluetooth@vger.kernel.org, seb.witt@googlemail.com
Subject: RE: Read the PnP ID before creating the uHID device
In-Reply-To: <20261130192521.246374-2-seb.witt@googlemail.com>
References: <20261130192521.246374-2-seb.witt@googlemail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2523550066164741234==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1227246/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.73 seconds
GitLint                       PASS      0.49 seconds
BuildEll                      PASS      13.86 seconds
BluezMake                     PASS      180.63 seconds
MakeCheck                     PASS      12.92 seconds
MakeDistcheck                 PASS      100.92 seconds
CheckValgrind                 PASS      226.03 seconds
CheckSmatch                   PASS      182.38 seconds
bluezmakeextell               PASS      65.71 seconds
TestFunctional                PASS      885.82 seconds
IncrementalBuild              PASS      187.34 seconds
ScanBuild                     PASS      628.24 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[1/2] shared/hog: Read the PnP ID before creating the uHID device
WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
#134: 
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
#134: 
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

/home/runner/work/bluez/bluez/src/patch/15038995.patch total: 0 errors, 2 warnings, 100 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluez/bluez/src/patch/15038995.patch has style problems, please review.

NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRING SSCANF_TO_KSTRTO

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[2/2] unit/test-hog: Add test for the PnP ID
WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
#121: 
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
#121: 
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

/home/runner/work/bluez/bluez/src/patch/15038996.patch total: 0 errors, 2 warnings, 109 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluez/bluez/src/patch/15038996.patch has style problems, please review.

NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRING SSCANF_TO_KSTRTO

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluez/pull/2951

---
Regards,
Linux Bluetooth


--===============2523550066164741234==--
