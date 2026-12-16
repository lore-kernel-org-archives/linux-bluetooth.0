Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448812;
	b=QBfzV8w2PO3wZCb9aQwy4+PJab7Z5iHPzpncwryYxOd5907nTArP5169+IyCXx2A8vAP
	 lDxZtKaW/r1gZi21KLfuw77qfwtY2ifCtNIhicmKMZYcmNIusRNl1ntyMpQauVd6fQV4j
	 GTtNqA6VrSi5tFrG+ysADXgFQBlagaqtScIEhYrWnK7iITv+ym5koQCSD8QwWat3dBG38
	 JhJtIZ4w9wR91Zlm8l8RDRacItdZtAG4dA4/TdSHmD/ExPu1FagSk6V7ktoEEfQBl5saA
	 nn6rgJK+7DZnW7jPLJpYPssL8Dkjk3wMIWtjIjPcmA0ycnsq8SXNnCToR3ecx6WUJ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=kWepH+JYtBPUTkdDnFL22pTUkR3ACn1oIcdMFko4434=;
	b=E2iOtyFKEC/c09FRxNpF75WsiWy1giQxNG15oB4Z27wenRmEu/cntlD+zOYeKZdxLUvm
	 BF0DV3IcmTHznIjpio0WvFyxGVc7KW96kyYHKTKhDQXoeBIjPEiCiBDFlxOi/NEdae+jG
	 YbJAEvGykIhwIa/Xs+oMqzPHHWAuHr/d7Ac0c4szPR+C14DzqQKnHggzYq7NFRTpH/17x
	 XpSEFz1BdWnQ3GQHVsCSQFaOni5wMLjyI1jJQI8bH6w8h8lFqvnbqLRQ1H3/vIJXimTas
	 IZOjzDbOqIsPCbxSoRTQ4o1AWWjmvsmCQKv85FOLPbbayhpCeDVPQZbR+rEDLMaJoxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMC4WVNZ;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC35606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 19:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMC4WVNZ
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91e7fc8265aso23129436d6.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 11:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448811; x=1798053611; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kWepH+JYtBPUTkdDnFL22pTUkR3ACn1oIcdMFko4434=;
        b=aMC4WVNZRcJVK7T776xZRKkoDH3UlUMW0FtfiQ38i6uwnVwHVrBLzoVgirpybFdB6T
         p5DfBL1558YlWiFqmGqRawA2+ZTcp4nPnUqK92APZ4vSkdCIwJ4HcNRSIyLdKjComoXR
         x4wMbERTLKNrAL2gxCQoEsbAjFRwKGiwLJgfzQMKdE4QnNPk+FqvmH2Y/ileWMxeO6x5
         cFe54b1yqpy9zxiWbzRYGsZJ7XNgfyA3imgjlokDtDCFN+V5loGnZnDhLrhBBpLZZC5A
         9QIB4ij15Yl3fBKbTKZwYwf2hJDUthqMOhbrW8jTc+6Kay2RDzbUxyINIj9Hb/ZjRWO6
         aN4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448811; x=1798053611;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kWepH+JYtBPUTkdDnFL22pTUkR3ACn1oIcdMFko4434=;
        b=27a/lRgfQ/vyRFnsdtTrM4QAUscLU3efZm2M0Ul6vinXl3xnJydGKyFlV62Ked2++d
         f+ehKmYBNALeMO0HMMrd6gAiGob5zhcPBAfYua++DL8/Y+U7nKcTWEl39QKJUEKx+mQ6
         U3iTFZyFABAWB2+jjzPpUHaskO17p/eFZVESJT2rCR9Z7wh4GaGvznsNTXKHRJ7SKK5D
         aEBsrWtbR80NT0Rc9JiCg25/JmvHF8Jix7YpeoVEfrvxQ9ZC6br2toeu2dnhUKQ0MA5r
         Nedd/l66p/Rpc7fkj5WcLf/dVbD4cqds3Zm8p+OcbiqFAHI1H6LSyr/u/o1ddcPDu4NF
         XV4A==
X-Gm-Message-State: AB4q+uH45rhEuVt0ueCaQgUaVqlDxmA0PTPB0yiGyPKE2NFz4hOHvqQo
	HDIrRGOucjRc2eqxnTTe4uyzYHKlwAfTGxBWwU8MoQbXyTVdxZOzzO+oMC1AO3jK
X-Gm-Gg: AZFdTZfJNjXKnszVTWtDwkrwwCDrHXq9206C5s5X/T6T2ihtFRV4e/BZ8OXcmQ/S4T4
	NM50/VT8h+d7w0pnQ8l2pxrzkYcYDCINsuwDye8uxaMUacZb6IZLfBt1pbKMf7WG5ikVhBDnIyi
	be6wNF7iRUkw5PbdOc2dRdXnRn+oluBt/fscS68lnaxW8RJl31SB4Ab1oLCL4qLxkpg56Pfa7Ee
	jc/QlMzK7PyiQ+7H5p4kGgj2cFjWOojiIlXKMBMsRe4k/XAOwpntneEBbPgUtidRCmX6d2F1Tlo
	kyc+178ZP1aOAZLgL9elCXtTgXnUbfICGPFj4XJZPqrT9wufLExYqmup8zr6wgJb0gLihYeY5bK
	1E7rBBgVUUftCDWjn5Yid6ed2sWjlLZwJddTNHNsLWr/65wID0ivUfLZ1R+1KYgiNPXxs7KRsBS
	IFwyDeQSleX+P1WadMVUvph6kyUUpVIBUVlvHTH2zN9BsOuAX5lE+9XjlUUrZr/WNo0WGvrZ7tg
	L/LOlzJf269VSud2YIWZv463wBXPq7yJBt31c3MFsMHYSgydJw+nHqftZrjqiBvZxRom7QXkFtn
	iFFCjQtx3A==
X-Received: by 2002:a05:6214:4305:b0:923:f2cd:daa1 with SMTP id 6a1803df08f44-9243587e952mr68728676d6.39.1797448810473;
        Wed, 16 Dec 2026 11:20:10 -0800 (PST)
Received: from [172.17.0.2] ([48.217.228.231])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm25117346d6.4.2026.12.16.11.20.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:20:10 -0800 (PST)
Message-ID: <6b22e46a.37bc96f5.27797.e767@mx.google.com>
Date: Wed, 16 Dec 2026 11:20:10 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1441356150753795501=="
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
To: linux-bluetooth@vger.kernel.org, asbjorn@hanafjedle.net
Subject: RE: [BlueZ] avrcp: Fix byte order of Addressed Player Changed notification
In-Reply-To: <20261216133412.4002086-1-asbjorn@hanafjedle.net>
References: <20261216133412.4002086-1-asbjorn@hanafjedle.net>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1441356150753795501==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1245453/

---Test result---

Test Summary:
CheckPatch                    PASS      0.44 seconds
GitLint                       PASS      0.31 seconds
BuildEll                      PASS      19.25 seconds
BluezMake                     PASS      263.46 seconds
MakeCheck                     PASS      3.38 seconds
MakeDistcheck                 PASS      136.74 seconds
CheckValgrind                 PASS      142.74 seconds
CheckSmatch                   PASS      261.38 seconds
bluezmakeextell               PASS      87.93 seconds
TestFunctional                FAIL      1521.12 seconds
IncrementalBuild              PASS      271.71 seconds
ScanBuild                     PASS      962.65 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts17-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3057

---
Regards,
Linux Bluetooth


--===============1441356150753795501==--
