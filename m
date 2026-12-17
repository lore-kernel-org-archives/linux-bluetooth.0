Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500074;
	b=eMwzna1RGU8cnJ4kU7fGP+iyGhZHDV55mon70m+EdENVg22friWloZkAkig7+kdGELhx
	 LiV1+l5My9SwvbHELi7dWjPeHHMx6t/hSp/A/1Kx/dZXj0IXXMQIWezfJMD0GI8uDmE5O
	 PvMxYwv5YTNE6MbocsZrHPGwXncQh80rBiAWnig6KLH/ZQlEVbdk0Yv+oIibr63/e7Hp0
	 yZPCm9z8I4HvEi2ulqVF2RFMqdmz+8d1lVQnUR/Mvrdqz5iwmDDJXyjiqoTb9YhmwmTAf
	 A/3q++tfeb3KIpDJFPe4MDaL97GdhQs5LMjFmLPkBVC0Gjli2O68ioMS62hoaM7v/gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=mMVN/K4m6THtKMMbOYFZ1oT+BwMU485r10dNMhhn0cM=;
	b=ZtgzzMI0KPirDLFDjhpvGYJCjK4447w3Hi8QPSQPTWnZ8VQgacsap9h+BrE+MY9yhDxN
	 /q0hHWHxI90F+XzvUUPYgOegkl7+oQknoXjLTKRdpbbDCr/SGbLy8P6piMs4Y6aa3Xy1y
	 bm+XnU7nwkFXBt0r6xnwsJ9BHhSdOuJelH/Q+Lg/CoA4vtfDnmdqfw6LrnHOYjdkk2Bmy
	 PJ2KBll9A4A9dHaN/kNKPtGaQ8hIFWCXa+Wezh0dJqxOnmV/DJJ5bpJnpG88DD4TG2SyD
	 yI4PqAKy5rmcxFkc4rkbUZXoLKau1wx+fswMhi2c5ZdgHP3XQbkNYjhQqv8UUvJBUvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bNsZ7F1C;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA1F606A680
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA1F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bNsZ7F1C
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2efe591a1f6so2064105ad.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 01:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500073; x=1798104873; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mMVN/K4m6THtKMMbOYFZ1oT+BwMU485r10dNMhhn0cM=;
        b=bNsZ7F1Cda53RpohUvknReBkbFuA7zxoairU3NHR5hZfsTjVNDXRgSIuUxT9ZXBez2
         TbFwwqwknPXBVIbKURvg0kHdzQwOgCAu4jj5X/ezRx3I2myJy+o3eic2I5SN7xMVSwhW
         3LkRUJ9C90dTGZWmaRRKwIPVZJI/YnZELKqg1crC8xKcZoPRNX3E3djlOOW44zEjwRZ5
         1qoFcUMU0cGKxlg8agOG+QOZ3tk/eoMgNJ5Juzi0OerjXt+3x9tjz0ZPGBldoq5gMerf
         Fq8oErBO1RpHCIIToCD9e5A8TifKYhMzX+KxzPq0tncjgsbTzcbSjjYKWjomffESG/6Z
         9OEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500073; x=1798104873;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mMVN/K4m6THtKMMbOYFZ1oT+BwMU485r10dNMhhn0cM=;
        b=aEdQmaKOwdBFgmJNP7X8orBxypa8UPVjTnBAQzlEafAaKZlurOxWtwj36LKw37bL22
         Q7/uvF0sKVcRhqspSsZJFObtN8Fy5hnRGCuF85Sp0Ztgdjsrwj3k3ErACoM87L9NF2hZ
         1VpJ3UILfYwqrvCJTCF4zJ9DdG27ynjLSLPde4LMGVAqjvfYTLqFUVTkIvxvn49z2NzP
         YnlcWGKQSbWHuXyz8ugVOV2k7Gizp4qUK/M1/FRC9R0dYeGbiOqrg5wGbS6aj5cwGnrG
         nN08tQH1uxkx/mYeXevNU5hTH2Z4eg64iHt2aSiT3cCfAQAkEYihiEAdmYpyKfbXFU8a
         w9Eg==
X-Gm-Message-State: AB4q+uFQHORW0vf5qfG7KiORuxVK2XKWuuh/Rzgxap+ynq16UYzVmJb9
	J6GmP9yppy/rSMCAYiKQV7TBpn016Ey8GQXD5wuI1QaR/T63mIFdvNydU0RywQ==
X-Gm-Gg: AZFdTZeCerZlgK3fmfGMFKncAdScvRXdZ9PvihCY27P53CnT3N3XcuoKtIVGUj+T/zT
	dGMpXxggxe4xGxJaZO0tKmBL/2Hcnd+IjVvwG8mnn61rjkqoxXM4/TUTJpPjo+GTQCAnufCDWyS
	lOdQQPztFBKVQIDIY24TSTOACABSUPBtNv/5cvKyhBSIb4fkNw5e2ZnSbGjDM+//0aGutsSB8VR
	V0mE091eo8jNxfWpfCmp80rO2HoRpT1BdUBUlXYLO/4a5jn14LodksOv35jVJW9jCIyHLuG9mre
	Z/N+cXIhS19sXAx0zcIt/0b4xUs2g6FSM7bJSGShO0xnQ48Ds7FpxK9BoSukqsbFyfeZVwHS8Ui
	i2yOsOHtngs7rFWoAvhvAXGM0plm/MQwEFlFMaa2jm3dtoLyjPtvt280ow0dNBdmBzzgNfQQt6D
	c9tadgGnlrj8xosscgbpREdtOWv8cFJ6U6y2j/WPAbcGzyFT45YWVXonuIv7TtRzBHOs4KdT4ls
	0JOoFWcag4Zf8/3Ym+AtjXyGnEU9w7zPs0432GvKdfGl8B/lCV6TpP2SztUOfHZHe+ASmcX8CQi
	vd+ObFbvfA+Bje32DI0xeEBhWL38HkRH0SOeeZHk/gyU8PtJXCsQo/gEsUeo+Q==
X-Received: by 2002:a17:902:e551:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f5492c0588mr11408455ad.55.1797500073319;
        Thu, 17 Dec 2026 01:34:33 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-137.us-west-2.compute.amazonaws.com. [3.42.157.137])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52fce7268sm37598405ad.73.2026.12.17.01.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:34:32 -0800 (PST)
Message-ID: <6b23aca8.ad70ce2f.b9680.66d5@mx.google.com>
Date: Thu, 17 Dec 2026 01:34:32 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2583535428875947360=="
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
Subject: RE: Bluetooth: btintel_pcie: Add TOP silent reset
In-Reply-To: <20261217023321.504760-2-luiz.dentz@gmail.com>
References: <20261217023321.504760-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2583535428875947360==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1246154/

---Test result---

Test Summary:
CheckPatch                    PASS      5.71 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.05 seconds
GitLint                       FAIL      0.76 seconds
SubjectPrefix                 PASS      0.20 seconds
BuildKernel                   PASS      20.73 seconds
CheckAllWarning               PASS      23.10 seconds
CheckSparse                   PASS      24.65 seconds
BuildKernel32                 PASS      20.44 seconds
CheckKernelLLVM               PASS      22.08 seconds
TestRunnerSetup               PASS      484.40 seconds
TestRunner_l2cap-tester       PASS      14.85 seconds
TestRunner_iso-tester         PASS      11.84 seconds
TestRunner_bnep-tester        PASS      3.12 seconds
TestRunner_mgmt-tester        PASS      84.71 seconds
TestRunner_rfcomm-tester      PASS      4.42 seconds
TestRunner_sco-tester         PASS      5.40 seconds
TestRunner_ioctl-tester       PASS      4.48 seconds
TestRunner_mesh-tester        PASS      4.43 seconds
TestRunner_smp-tester         PASS      4.29 seconds
TestRunner_userchan-tester    PASS      3.17 seconds
TestRunner_6lowpan-tester     PASS      4.33 seconds
IncrementalBuild              PASS      25.43 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v2,5/5] Bluetooth: btintel_pcie: Add KUnit tests for TOP reset recovery

39: B1 Line exceeds max length (86>80): " create mode 100644 Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst"


https://github.com/bluez/bluetooth-next/pull/1400

---
Regards,
Linux Bluetooth


--===============2583535428875947360==--
