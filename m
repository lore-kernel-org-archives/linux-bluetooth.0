Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797103946;
	b=SyDxRZpyDbANuJrXODvbHpccVS5cbgNYfQnrDd3GyERCyesF9BKSukd57jSkWxnkfua7
	 yWyEC5bz3z9QVvAoXpivCNfVx3SocphzUkeRAivrDwVLixrlgXQRHt64OXKuWy56akIw+
	 eDGITV3Gywn21XSkz8gWvn9p/igDy5R9a+egH/eqlnblfbYP6QjpHou8A6bklZ7OPpQk4
	 zNIl4h0C+oVJLwYfH6NofLaVGtAHllFVFoLTErUkce+FP/quG+rI8zhnFpdq6NiraFC1F
	 ctuZz07PUQr2RWuFwHEiT24Wf3qoXnk252s71VVMJDKw5lh+1LWj/khZU2wsUBtJHqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797103946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=FW3r5wWxEXPT5wayDXM3h+q6SV8tk5zK06py6YCIKwk=;
	b=LrTmS9BvmDsVXVNRx0ElLpZlLlLtyfdPkwZRu8a0z5ZTbAk//lCbiQsL8JlDDrG5iP8g
	 s20ykZD2ySoU0H4tZ4VjKVExdcAPFTpuo7ptLGM4BDOM9xqM7yMyOVYv21N+wd3YjGP8g
	 xFYAQAoRvbhqIMnextn+IEcgnHRKDmQ+Kunga+rdejywZMrN8bD7qshVFwzheRejLTL16
	 ZIDwQRGBssgpWOpYBohPfsZe8yCirXUNxLH3HXr3s0cXfLj0NdA9NFlBB7rwAREVw2LKw
	 aoy8Pavh3IOQ0N90mzyfSRhdUlYztYOXgbBo7FgJ9lgwOS3UlvTXVZdqfcuukn7NjQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slCXNRMD;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757D3606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 19:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 757D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slCXNRMD
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921d4d38913so21835266d6.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 11:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797103945; x=1797708745; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FW3r5wWxEXPT5wayDXM3h+q6SV8tk5zK06py6YCIKwk=;
        b=slCXNRMDPyv0TsmT59Xg3zjGIYQAtAklPNEscGcgPOlh9Eqeb5ScDacp021c47dov1
         SdLomCAT22mp6IvqHZWnjjfbkUwORydItE65sxkLfFaMbrI6Fk1v4uM31V+YscQTOe/z
         YOSApy13B1zUYfEO3qBmNCmWJIRsyfJRKt7H4berb9c8OuTlXkcFRgIWj+qwQWNv4Fub
         fEujIoTh1riWFihEMVx78BCf9tsd3qKLBHplilz8Mp/F250C9V9wxEhrUsVW58hma4qG
         yzBrogktXro93AEjqTS8471FXS3nDF8PNPVAFSLated7erg+0c6WIn1TspEADUWsAkct
         H5ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797103945; x=1797708745;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FW3r5wWxEXPT5wayDXM3h+q6SV8tk5zK06py6YCIKwk=;
        b=JEpofnhNnBFTnbSNXf1sTUxkvzBCQEicBQLbfa8LtWXUIlKMeXUSCbVSZHzV9cM3aO
         EiT7gwDhFYhHy63GGrq+SwFTRW01gy1YVnkbSK6X3hhbinKFFREpDE7tqQcHig4cw60z
         VIeK0eCw3hVqO3UwUbo01T2AzmPx4Ie26Y/jgW9bmlMJIlGSyx0YCE8YbHAOIk8/6Pyt
         behyrGW5gO3QzAkdtd3L+YygXzdrQI+d7afOSgZbl7pvW7OqjyE5qDc2eO6pY0SUJtOU
         9QNpoepZH6bPbMn3iMt8x+qjmWNCjCFWkVV+qDEijRJ97EFalTT9M85bWC3LvAtXbXEm
         T8hQ==
X-Gm-Message-State: AB4q+uHTjxyyCfCylKiGlWxtE639Xnm+jL4RRQ0NnpSpLWy/aYcp8IoN
	iGkfRmGNdtVmMhYDJejSoKPFVnbkhtgmLP9Ct6zAqNwEQJUCl2gnBaXVwZGbCw==
X-Gm-Gg: AZFdTZeRgI00+sZev+1yq306df1iP/48YBmqgb+7y1w3MF5DXbxImi3zSr6Kj+fZHsD
	JNNJVPWeqwhpzpMDqiBiSJOt6e3CUDuQtmFWrSu5QI6lQuQ7vn7supYVgP34w37jIcIbftL3AyT
	hEK8srNrNqmrCwDPOqnQqHQR5OeErtTMlrHY8WZ9Hgs2975ETrYyiDYC4eIWTLSy6Vw4eaxzMGQ
	g/cPe/zGJof+BZRlploEReR5lwt6qCtEmQbdekijrHziRVtkhHwy7U/CqW2UDkZu4qSP3LGjrC5
	hBkHDg6YrWi65nSGXXsbcrV9TjCBfVc/7Ybrt1PoqIjjVVnvheMehmwXVOYtGUsg+SnXgZvRh1Q
	zEQqP++t4sAP0vCo9b2Bn9DBuhFz4qDDT1fNhVumgcCtKcdxcu9qnPazcneNCe/Lll4wTzOXj4H
	5NqezQ80HkxEugZfHk4NEH65YGjh09q2XdhHGcN8Rw1FGWlAkThQ8eKY51dsSkH1ThvJ/60LVP6
	pG+xOSUVrkL3ONG4iLVDYzn1H9gMHQRL0SR+hGjxOmVB4BUXhzeWXoKTjnLxaF1RGPgUkt9UtI7
	BvFhOlrSiQ==
X-Received: by 2002:a05:6214:234c:b0:91e:b546:7b4e with SMTP id 6a1803df08f44-923fbeb85c6mr33112516d6.4.1797103945265;
        Sat, 12 Dec 2026 11:32:25 -0800 (PST)
Received: from [172.17.0.2] ([172.206.30.248])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92405a09867sm103206d6.13.2026.12.12.11.32.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:32:24 -0800 (PST)
Message-ID: <6b1da148.469c5dfe.2281eb.26b8@mx.google.com>
Date: Sat, 12 Dec 2026 11:32:24 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1092297751711987500=="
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
To: linux-bluetooth@vger.kernel.org, kernel@lvkasz.us
Subject: RE: Bluetooth: hci_sync: skip LE Set Default PHY if only 1M is supported
In-Reply-To: <20261212-bt-phy-fix-v1-1-f876603b5d19@lvkasz.us>
References: <20261212-bt-phy-fix-v1-1-f876603b5d19@lvkasz.us>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1092297751711987500==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240666/

---Test result---

Test Summary:
CheckPatch                    PASS      0.63 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      0.31 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      21.26 seconds
CheckAllWarning               PASS      23.77 seconds
CheckSparse                   PASS      26.88 seconds
BuildKernel32                 PASS      20.16 seconds
CheckKernelLLVM               PASS      22.01 seconds
TestRunnerSetup               PASS      500.54 seconds
TestRunner_l2cap-tester       PASS      15.50 seconds
TestRunner_iso-tester         PASS      10.97 seconds
TestRunner_bnep-tester        PASS      2.88 seconds
TestRunner_mgmt-tester        PASS      83.84 seconds
TestRunner_rfcomm-tester      PASS      4.11 seconds
TestRunner_sco-tester         PASS      5.05 seconds
TestRunner_ioctl-tester       PASS      4.27 seconds
TestRunner_mesh-tester        PASS      4.12 seconds
TestRunner_smp-tester         PASS      4.01 seconds
TestRunner_userchan-tester    PASS      2.86 seconds
TestRunner_6lowpan-tester     PASS      4.01 seconds
IncrementalBuild              PASS      18.98 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: hci_sync: skip LE Set Default PHY if only 1M is supported

41: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1355

---
Regards,
Linux Bluetooth


--===============1092297751711987500==--
