Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892998;
	b=RcbA59sKDkkR9D32nEyX7OkPlpkez/CLc3KxhJPnKZ+3haThJFR3sjxWLCrvyZXDlCrE
	 rpneQtZZhDk1qX/Ri3kJeYpC550jIj8upJhbrppZq7svaeH1jPVfu/SXT/a4iQA8BxOG+
	 XK81aP573wHPrtmt12uWjM0rv0e+9DF16BVW+g0TKepNebH6ptaXnWvSU65JjyEjxtJEm
	 YJwRV4gYvrduZWcM7zfkEVwWJfaPslpsoLoZzmim/A3nmZUAnZb1YOXo+UwZJH56xQJsm
	 us0LuE19lms/Yr9n3Sm/bzHUwGWHSR8RPU4HQObZvc+WELZYPaP2ldmQSvoECcuDbLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=tHWaDq/6hPTv3vet3fmjpqMtmkSLlTQ2F2CIQiJUgvA=;
	b=aggT5HeRppCIT5cuEg1WGH0e+Zxix5yDJqOQA2y+52H47y2qZyKfTpr0jsecFwINzqPw
	 Np4JfxEGq4Dl1RZ8X+oNXYgu+HnoghPV0aZy6kQajgvnMmDYEScwSI+22tC+0SneF24VI
	 xfckPgg10Pg2Tk4D8vqNkkXcPE5t0T20fyE74NOo7z2MEJIFDNeGb7e5/HGWcRYvQa2wT
	 9JXoE9gT/6YLNJPehVIgwnzR/W9eU8eujnA6Nf/4WZWppS+hKff0Q54bViqs7kTxhy6fa
	 7qVqg9U3bEHq/WAk/a+Y5JRb82AToS2vlKkvYrwu8WXWaY7veNTf+JHxkEFSyMZJywA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwAbWZ7D;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C17F606A31F
	for <linux-bluetooth@vger.kernel.org>; Sat,  2 Jan 2027 12:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C17F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwAbWZ7D
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so5084319a12.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 02 Jan 2027 04:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892998; x=1799497798; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tHWaDq/6hPTv3vet3fmjpqMtmkSLlTQ2F2CIQiJUgvA=;
        b=IwAbWZ7DRxB5lI0mSX7sYG/SVByu/2Gj9+Evl8qQgI3a7zOne5f3TDI7+WoqPuUT/U
         DgPSE0MCoz+T9eVCjY3RJFC+NxdX3rh9CZcqPNWv3rmT5l5kyhTwkQ168JVWsR8kczJn
         AIeSrdeeIcylBwS2ny5xfuXnn/MRonoKvqxYpi+uxj1DgHbNBcWA5wpQJYjX2oyEHPXe
         IfBj0aNZ3amydUVJve+Q+fsqDfqaSM7jPkuqafPkow5+yXt4CYzvaZMOYyOc1CmU+P3i
         V6laYi8qHz3ygV8XBEqQKkSZY7YnWS/Su6tEjhS72KaXSzF/mRT2oZ63R1aJa6peJNVp
         +Iog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892998; x=1799497798;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tHWaDq/6hPTv3vet3fmjpqMtmkSLlTQ2F2CIQiJUgvA=;
        b=xT6ce+19QP+EnAii59KX/p4rt9yNCPOuSXzjILbTECr2/ldT7P+VFucdrakcxd8Ek0
         VGhBzRhTS87x4b86P2z9YbJBd1a8BMxwLv/KEaY0PnW0Sme8CUlU3Gp+VBT2KkRFbrF5
         iTgojIof4paeA0wB/F2wZzt5d3LRAr2Brb4ReJQSHY/gobD0z1CvcpxxQUz25MDSQe3Z
         /3V4e5P1V5rqDD589bWeO6SH1T/uODSMWXEmBvhJbFSg0x4mOc34W6kUgXg1QTQf1C+g
         0E83RhBICnpeJWibyl4Jl85Eju6PkYBWJVm5AKtgOvLaFei5a7f6ZXvEnlNtgbwkpGU2
         va5A==
X-Gm-Message-State: AB4q+uH9GaYqaxpTtH99rrih1uTHFXSvRwdCPzUzJryGc3ROiPk+jzBc
	koZ6pe1QyTgCDT5pVFxHCucBpgHlM0+qOza72CgM4r7IlwuXIYREu7OV/wndDg==
X-Gm-Gg: AZFdTZcgRvWV1e59CWATEvdAAniXNa67wGCropfLYazQzMDFADhshjxh4PfcaLHp+GG
	Hsfq42ummy4GWn6sBVgkyPrhz4s6pHuRQSmRZp+2OrQ/YOX/L5iWMBDuzanw3aqf+ZUcimDUrDK
	QEwgckV6ysNktlrB7+lz+pWJSNwbgd3MkyTMRHbNiT/P78O/Xmef4FEoQ4thIDKrdKPyugK6nmu
	x/4R/Owuiv9YRZnZy9zAPKsW2Tzx5r2hVGVKjf2+eTZKbhkpUq8MbaYIHJm/LVDa5Zp9dUvj5sC
	QgkUj6F1WVJWjAPlsRNH29aOSo+1QMYNPebg9y22Q8JdQM1wGGyijBpfOCcL6Fb5znLBYXJ9fV3
	juFIaHomCGgqjMURmU84z6p39MWXRCOLaf1fIv2yy0Fpg6eVExlE2Tlo/RZzFJGjcCoyP5Jdcg7
	EyQUzT8N4TqK4FFbvGoihzDYEyX6rspw1qr6xymRziwOgOVYMPVYmkbeuAINNnBYZ/SWsF4YMYP
	T9HFhPy9c3hin020j7WHKQcBc/VcuReVGEGKLFKjuFJqio4S/k2qpfz7ayzv9GH6heq+Ii218nq
	fs+n1mB27KG20eamM47SM5diODnit81324K7UEM0EfZECJy1dRHBcGOq6K8B1A==
X-Received: by 2002:a17:90b:1c09:b0:3b9:be5e:2bf with SMTP id 98e67ed59e1d1-3bbbb0e8995mr26368733a91.10.1798892997500;
        Sat, 02 Jan 2027 04:29:57 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-122.us-west-2.compute.amazonaws.com. [3.42.157.122])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4d735c5bcsm3230085a12.29.2027.01.02.04.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:29:57 -0800 (PST)
Message-ID: <6b38edc5.265e77d9.394a8a.875e@mx.google.com>
Date: Sat, 02 Jan 2027 04:29:57 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3111586645453015209=="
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
To: linux-bluetooth@vger.kernel.org, mail@alanhan.org
Subject: RE: [BlueZ] adapter: Ignore duplicate disconnects per bearer
In-Reply-To: <010001a2d4fa8f8c-533e50c7-43fe-4251-8a98-4d0081532c85-000000@email.amazonses.com>
References: <010001a2d4fa8f8c-533e50c7-43fe-4251-8a98-4d0081532c85-000000@email.amazonses.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3111586645453015209==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1258734/

---Test result---

Test Summary:
CheckPatch                    PASS      0.21 seconds
GitLint                       PASS      0.14 seconds
BuildEll                      PASS      13.03 seconds
BluezMake                     PASS      202.23 seconds
CheckSmatch                   PASS      182.29 seconds
bluezmakeextell               PASS      64.70 seconds
TestFunctional                FAIL      1522.65 seconds
IncrementalBuild              PASS      205.30 seconds
ScanBuild                     PASS      695.14 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts20-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3132

---
Regards,
Linux Bluetooth


--===============3111586645453015209==--
