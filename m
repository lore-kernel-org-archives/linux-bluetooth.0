Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662835;
	b=xE155YxIjK/ruxg53TUvb1mqvwG0mUGADPDeROki1i1LfrsWbiQ+rEY81RGrzIdJ5c3W
	 tBR+LP8b6H3yf0krzDfiPNV/2DjXil6a/92pHvQKQ0weCMRiNLpU5M2l+Vy2UFOMnzWmF
	 02d7pPSGrco9fwFEq9Mo3uje4Xjwd8Mlkrqi0leq8IfX+U6OiBYaO96XPd2sdkSq5emaN
	 T1lkup3JoRCySaSSyBVrelaBDtA6fXGy4Fk2PTepChXCHs30A2DG9FR++OU5U+wa+75zo
	 CFpyvu2Kry6Lp2AJd2r5Jd/FPDIX78pAVRVaswCt7wLT4lq2XL0CQLKdYtKGX7Bpj+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=at9eeUXrtJ5LTZwvgRAjoscuXnhkqyyS1B+4Brg5+38=;
	b=TyL1pllxTENAeuNNQXuEpvaIOjJHUA2l8YplCDs2xYGtfu0qfiNiodv6mHKE0Kn5uQaF
	 pDHLGIDTAKC2Zj0kUXEivJdluHtYT2vt+u41uXZsyDIuTSXXgl5Q0bjzy3GacrbjzQrly
	 pIvZFzyqRSZEb7EgeMtaZ1hpHP1coZ+BdlodabjB7W9VVzHAs2o1wM+0nU23k74lnc2jw
	 Ico9FgfVnjOE0a0jsVL/XkBrmA1dZKby6GwADO7ZbGYH/l04AspAoi8KdHHZd7hmJFpRn
	 IF2rpWOvCsVOiYbFHidw7H4wkg4hFIqzLIst9iKfofMbUeIDXlYD365W68zv97hfqiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihkIDrPn;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166EF606A326
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 17:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166EF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihkIDrPn
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5895530c88.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 09:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662834; x=1797267634; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=at9eeUXrtJ5LTZwvgRAjoscuXnhkqyyS1B+4Brg5+38=;
        b=ihkIDrPn/ytKbmkJmx9zrGvGgctiWtS8UtA+pIItyNujt1MZu0E+i6LqVZJ32MP4A2
         2NoTraQL46fcgPkkg4c5EG5Kf1zGmCrn3jwJU2SVlktpjJPKz1BxY86JfqgaODQoiRP7
         jV+hRATBIUo0dXpj348dPM/Rs9gwIbQAAF8lb2qhzf8uSSU9GPCBpm4kyXhHY7rpOaDB
         O+cEEApaUxKmohUuSLyH762Nz4Sjuq5z6Yps6yaPUhocwF+7ztXc6gbqh3eaeqIFBiiK
         tkZZYjYg8FgoeMArV12b0kBc5Y6rRkB9TdRFW5h86i+W+/9B1JUCpIyT/3zTjGLAtWKN
         69Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662834; x=1797267634;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=at9eeUXrtJ5LTZwvgRAjoscuXnhkqyyS1B+4Brg5+38=;
        b=EnoCuh19c3ayV2avnCKmZqgtUFfGoxTUnrKsLOShUuy0LkbJozy/oLvjuezsRbSl0w
         v2HGdC/6Cw/DbJB6Af+jbCkxF+iIb75SfyvmH6ZtwpigXrGt8HFbQ6o2sSLc43A3bzC8
         7DHQY8/Pel7ZcBDGX3kXniHGkfhUoeG03wkzHL+d6eoa8niSCaVFGmabh2EKh861DXrk
         SHvwttBxeKiOumV/0DFpG9Oh9M30gI4dkYSWShET5m9PkqJ+7EO7DEzMgYN2xhRVwbxA
         vs1O7jtDNxdtyPV3JIDCeW3GdTAaXjC5AzIRxuIzj/gQVhgGkj8QmI3Pup6OSHfWwwa5
         SZJQ==
X-Gm-Message-State: AB4q+uFityTmgNAfzWx+8dn8OxZwU9oFHOF0mFTt5BJQHxSS6Q4rJtgf
	V3ldk3D2wpvIuInd/uQiWHicD2e9W13cRBoIJazWcocUoNImYjKQalnoYn/j8A==
X-Gm-Gg: AZFdTZcyT9KaRbX7mDe0IAk7nb2DTpLhShBgsdPBMuK4j2rAYsX+Hnm4Al6nG3JRfrp
	duSLYbqYF1WXsjRDul+iTPuA/E+Ip3mftc+NwF3vdGATOTUt4Nwi82TyqYdUsitc4cQa2N0kX4H
	nwe/+KGzs3Ve9ZDD6NMG9wccOh0neIHTDWk0j7u12C7r/70T4bpk2Zr7GVjbS4Fwkws4t4OqBQx
	GUFL89MnkpGk+nKzeCck+5SwhrSTjCUV1ZXTooidEmo8PCPlKgexcuCxIrMuXa0+TFI2GSGIO15
	xS5A+UkgJorbzqDQlw9rVf8V/c8qlvfzDeMKafD/tZ4Z1TG3+TJ//eHRy1P6eyFnCwBNi2dTADI
	Aq8rp8YF3cV6XPq2iEYS/mM4CaTw15cQ3RwaEn4hPE0gmgmRyyUtOwVbavGJnqrTAJdKLdYY8G4
	RlDAMsn8UJy/qEAFF14qWnldEKqqbW22qQDkzeY87xvIdsLx8YWy60N6pVU5KZCL1hUEx8DnVFb
	2bF8CxGqeuRh3bsmKcj8t8mwPhacdvrlG/i1gV10XyWouxPP7/RoW3o1ebWvsI=
X-Received: by 2002:a05:7301:4185:b0:386:b2ac:1f17 with SMTP id 5a478bee46e88-3875212bab3mr14794642eec.7.1796662833705;
        Mon, 07 Dec 2026 09:00:33 -0800 (PST)
Received: from [172.17.0.2] ([20.55.162.192])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm50114199eec.0.2026.12.07.09.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:00:33 -0800 (PST)
Message-ID: <6b16e631.352d1d53.58859.e528@mx.google.com>
Date: Mon, 07 Dec 2026 09:00:33 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8860680516653697371=="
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
To: linux-bluetooth@vger.kernel.org, luob87709@gmail.com
Subject: RE: [v2] Bluetooth: hci_conn: fix use-after-free in le_conn_timeout()
In-Reply-To: <20261207065313.506-1-luob87709@gmail.com>
References: <20261207065313.506-1-luob87709@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8860680516653697371==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1233944/

---Test result---

Test Summary:
CheckPatch                    PASS      1.51 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       PASS      0.29 seconds
SubjectPrefix                 PASS      0.08 seconds
BuildKernel                   PASS      33.59 seconds
CheckAllWarning               PASS      37.23 seconds
CheckSparse                   WARNING   37.97 seconds
BuildKernel32                 PASS      32.00 seconds
CheckKernelLLVM               PASS      35.59 seconds
TestRunnerSetup               PASS      764.72 seconds
TestRunner_l2cap-tester       PASS      15.03 seconds
TestRunner_iso-tester         PASS      13.08 seconds
TestRunner_bnep-tester        PASS      3.15 seconds
TestRunner_mgmt-tester        PASS      89.12 seconds
TestRunner_rfcomm-tester      PASS      4.53 seconds
TestRunner_sco-tester         PASS      5.61 seconds
TestRunner_ioctl-tester       PASS      4.69 seconds
TestRunner_mesh-tester        PASS      4.49 seconds
TestRunner_smp-tester         PASS      4.36 seconds
TestRunner_userchan-tester    PASS      3.24 seconds
TestRunner_6lowpan-tester     PASS      4.44 seconds
IncrementalBuild              PASS      29.30 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1301

---
Regards,
Linux Bluetooth


--===============8860680516653697371==--
