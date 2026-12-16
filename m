Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410995;
	b=odB+BvyEsnLPOnMOKMiNGMuojcoUTniQxAZVMbkAdWWZaxHpXZuksmpmfSAA9f8WTPwM
	 vLhC97b91AwI8fg9stwsvPvUk+B8mZVoa603AyIjF6Lov/1psO/EGnaertRZQHpQl32Yq
	 3Ga3fIKt1zWHPyR8r1D3icYs4N9Up1ty19TeV+gsMOR7QCBH7IGqEOBQ4MmUZ8EwUUp7d
	 ejopBRoneqOX25UwwVP0vNThOZLEQNs1Jac4PEyo6RY7QK22weTjOsKBX41rgbfkiHGrz
	 Q51C6TlvOoez9dIDaqbcx6UljE19iKmQ3DFwMdYnTcimlPv4Bk504DGvaUFjpPYaMhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=G7gUi8m1gvKJ0AtSuF4/9AzgFuWBr3R970ZjCo5kDs8=;
	b=t1t0U2fpxM/VBjPZ3ZpykjXm3BWLGRJKgSfJc4/chD4PzntF48tLZUop6TlCmVMZQGmo
	 9gbCOJUk68hHUaAnUBwch5Kqi8b99OaCbEiQfEDCkukbLOqX3nY+MLqvN5MHEQM2kqzt2
	 PIe7u7cxhEp2cNAcQgaoDmN8X6DwTrUh/DlMbHcbkJMofc6xjL11kt+fHwnTNxtPL96vh
	 hEeXuSDevtZyVk2pdQ+0i8TcDCpmVc6WBG8ugMzBjUJPZb5OLSSuStH1m3WKFpW+HwW1l
	 wipccv6fFA3mf7TwtHZ5YlLNHq/HN9dGkckGono3g/BsTYu3PzG5BZ/LVgnRbjswykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGA0i3UU;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBA7606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 08:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EBA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGA0i3UU
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94bc68130cfso156715885a.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 00:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410994; x=1798015794; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G7gUi8m1gvKJ0AtSuF4/9AzgFuWBr3R970ZjCo5kDs8=;
        b=YGA0i3UU/A3yQjknvy9a4Fc2PB7r3qCyEl1p143lyF795fHuIc0+Sz0yyP6a9/TE3J
         M8NMp7q7mDK00PlqRJXZ2s0ZPA1+a5vI4ftPML5+Ld9ApM3g3Z/WLPtEv3GOFsB3a7K8
         70AXXQC4CpD4C8Yp0v+F4xdk0Ch96kpPvI7iNkKOV3dOTOQkVSoCFGXQBkfOY6OR7E+e
         hG5tqpTzqKLWSpRrIeyktvz6Zs+A7BG4H/QCovqWSp6BTkqAE8VoZlaJwKFIa+Sd6yUq
         bahQZZvjR/fXi4g/sgFt/H6u2zkwEJP+3ID/JkQZYcIDCR7AKlOQUHIXKArxoG8EbVcK
         QCUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410994; x=1798015794;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G7gUi8m1gvKJ0AtSuF4/9AzgFuWBr3R970ZjCo5kDs8=;
        b=BePaGHMYwQEghwvld6Clu7Y0ofQE7bCxD9z0I86eazXfmtpYeholpNe0TucnuHLzWl
         Y3JNgL+Csv1Lc7gmoY0BPxfi5arEc+L63J1tF9DAMA5UK3olGaEoRxiInzUW8aD6uDO8
         RPZkHCl2bZm2dmJRDscrKpaBAHygz42SXZz1rPuSvAJoH9pHFaoYBSg3vkwSb3p6udqb
         RwEKp8Cva6IrwX8wiZsERNkOVnFiWazgRtmS8liTaBzTTDhmKWO9uWD+qkhaLN8exPH2
         cvL6KYRO0DYpqOtH3ivIUdHUv+bssOEvLBVcb2qs5v/m6RAwrgIFY1h2djjDAJ84+rKG
         oujw==
X-Gm-Message-State: AB4q+uFubCGyfzgyaZt5aCeGXfq2f1OyXknfALJ90pBPeOMx0LS74un8
	5mhto72NxcoPCTGrrkHl/PQQjHOLsfi+aUYG3wZVFJDcMSH/jRNsL+U4m7O6eg==
X-Gm-Gg: AZFdTZcdl+W1yTpQVFpft9CmUyXAN4Xb3QLYAUYFAcZhjNJ0o03oQzP1CFM/XDAmQTq
	W5BEeEF8ctyjUq1N0B8YgGrcQMSH8S0adj/74D2hcMntQSM3E5UoyZGEXjJDrVfW/HrPqMMMA6d
	1dA3OkToXgrxnRgK6IjrpVuHsU6P0ihNZWLrOGJgx61fGnGNhknctBm0EwIvADBW9vYplXw8H+l
	lzZC/KnuFA9cVuQBKWmu/C58oa1udrKmOqQMcPWRBaEZHbk2+H/FwXKHE0ADTpgRaCHrwRXn8hB
	Pt1gL1OMHbph0Wa5i+8qDHk/HkViMmKeTUYsHKEjs1+3Tzrt1H5pgOXiqAZITXXE15n4H+MiQUd
	TmonP2EUrKdDNQV1L/GqSMPpmZGYaIFTz9Z+hy5WjMlx6JVLu9aB0xG9v/WIVgcpR2G5F0dZBhS
	kqBvKgYEhN5oXf/GSzjbpsdgS/6Pkx1prle22qaTnr3/hbb/oQaZtVmtI6nDIyuKSQXfOW6Oqpz
	yiSQQas19jNro7V93wFhjtZ+DrK+iOR9hWexViS0Ugd0ZtlPyF2uboUbsXVT8jJ86M0a056QEf/
	r33rLmk=
X-Received: by 2002:a05:620a:414c:b0:949:ba11:9612 with SMTP id af79cd13be357-94d80c01a36mr249426385a.69.1797410994421;
        Wed, 16 Dec 2026 00:49:54 -0800 (PST)
Received: from [172.17.0.2] ([68.154.93.56])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f5a6ac2sm133418485a.42.2026.12.16.00.49.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:49:53 -0800 (PST)
Message-ID: <6b2250b1.b6f8c87d.19aa74.134c@mx.google.com>
Date: Wed, 16 Dec 2026 00:49:53 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5237167687375091114=="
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
Subject: RE: test: functional: Extend discovery, HoG and LE Audio coverage
In-Reply-To: <20261215181525.1730655-2-luiz.dentz@gmail.com>
References: <20261215181525.1730655-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5237167687375091114==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1244543/

---Test result---

Test Summary:
CheckPatch                    PASS      5.60 seconds
GitLint                       PASS      4.24 seconds
BuildEll                      PASS      20.48 seconds
BluezMake                     PASS      319.41 seconds
MakeCheck                     PASS      14.87 seconds
MakeDistcheck                 PASS      150.52 seconds
CheckValgrind                 PASS      362.18 seconds
CheckSmatch                   PASS      325.13 seconds
bluezmakeextell               PASS      102.80 seconds
TestFunctional                FAIL      1806.46 seconds
IncrementalBuild              PASS      324.30 seconds
ScanBuild                     PASS      1239.82 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts17-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed
FAIL functional.test_bap::test_bap_unicast_hog[keyboard-voice-hosts19-vm3]: AssertionError: Failed to acquire: org.bluez.Error.NotAuthorized
FAIL functional.test_bap::test_bap_unicast_hog[mouse-voice-hosts19-vm3]: AssertionError: Failed to acquire: org.bluez.Error.NotAuthorized


https://github.com/bluez/bluez/pull/3056

---
Regards,
Linux Bluetooth


--===============5237167687375091114==--
