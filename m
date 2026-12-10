Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880659;
	b=1cx8DjTGgvMSM7aKOVq35DFI+jn6iB68jcb9XODvpIkY6asOdSCqBdYD46v6RF9iCdxO
	 SfC5imrlCjVVCl7TaDvo12x6T99zZpBWXloKhb5fWseyQaZrlPF0bYQdp5xabe2ZXIPYg
	 cIrTOrUNFKOsSfzg0JEqNNMDRt18bQEFye2DecaTAqgUYvAFhQ0moTNj2gGsj/paU8qkc
	 vxIMCftlDpXObjOPdAhKUUC5q9QcLDKbvmXRxN9bK+Ng2jFJa6ftcKw2+hGT3J3e57FGq
	 fKWJ8awOyxLjggN65q1gZgGdJ6yTuoe93fmwAlxaR68a5h3bIckQbi04NYDF97qIQ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=b6DYUtpyJ0v81tuoFsnHifEsWyMXSQj+4sP2XWtPbtI=;
	b=4glIPQ5BUVl6jDbV90Mpjpz4PIUS7j8Xb8lG+QAZULjmx0Qsza0Pt+oSkiMIYsx4qs4+
	 O+b69MKioSXfyG9nMAdPE7wOOMsDJhY5uBF2G/5E2kycyB5L0pHdpAvUTYbot9tT/BihU
	 BX6q1aW+KgNtzFul1j+mYLNzybGXCg0ya46kDgmxFFz1kcNdDB3f2bds/dysuH+wRPJj+
	 1t5zEmsi/u9Q0TyHb5FllTKl8molOVr8b9cYxSlMqMhE1CO1SIakdppLjQwAY/QGzO2cf
	 //m4X5Nwk7KqCS/Bjkm2XgDr30++E67mSTIKOx9plW3FN9Y+Tw6h8VO+DzvcnFYe7Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpCDNz4U;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2B3606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 05:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpCDNz4U
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57f86354295so784478b6e.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 21:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880658; x=1797485458; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b6DYUtpyJ0v81tuoFsnHifEsWyMXSQj+4sP2XWtPbtI=;
        b=bpCDNz4UYPDdlCKSLyeog+M+I5tYd4MP4uy+P9lK0IaW3F2ea5+eIMuu39Py9L2TQQ
         wlSvde1U8Yr8qhnJCUtnAEz3wPeJjHrln4U8bap7MJzj0zYymweurB/K1O/ySyY4NKok
         UrT1zu5Gx+CV0Ibn8Y6TOZd2anuttLw+/I93hshd9i7Ch3KG4xdxE+U0XGmYOxcEVEY9
         YMeRZPXTsTZmcH5/Afl0mNy0+ncEwT9vSinvtinCkbjd2B6zDTSd1Pw37mpic9MQ6nQ0
         7V/Hj23sWN4zBtumurSY91eOFMSU87gRTyauBsQRGHziH2/ID61Nqj+Cxfq8iPb8ulMb
         7KOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880658; x=1797485458;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b6DYUtpyJ0v81tuoFsnHifEsWyMXSQj+4sP2XWtPbtI=;
        b=TPviW3vRfQbfg5aoyRlvcAtOM/Koi+pfIdMga6y7mCCUDSWVnRU/sK+7cHGYyis805
         8YyjnBQlqGPt5R1mvOeKjXTDl8lyoL7WELf1JanOEEF20xv9CkT0+ZvCyGNF7A/C4s9Y
         eZfXdisCFS3RTSpYO9GkVCzM1psW0QKqhK8tV3q3wxbGUfYbQZzZeseivBdjZmXjCgqA
         tr/pPXrRuUWfRcwhoQbZuNVXLqIjB0H1SqicO1Nd+XuiTShtWOKHrm86bwvykl187JmY
         BBCzHf8Rfrdb/TlyXbhJnwfb8nft3h7Jn2N0/WbTJrOuu88K4nERT3pyuzuOMAbyT9t2
         WL4w==
X-Gm-Message-State: APuU4Z/KF+U9QrCcRBI8MqobCD6h04p7kK31bFv9/4Xz9AHn4huXPyBE
	53leMPjIs6DwPpkbOTVgb7imiUi6M1+kAhtUugLGb4HXcx97xscyB8LIQ0Rk4A==
X-Gm-Gg: AZFdTZdsOxKwDQ7qoixZN/o/mGO7km7wcpyf5sUuvR4dhhh7B7wi+kTd2Z39oFs6VLf
	Ldnt9DN4rqiMiV4gzvtDpFSN4Onh0pWse4h6rNOdXqO6h4qUxIGEcNFt6N/6XYwWrhep5uO6IH6
	Hj0w8bz9+EdDmYQUMwBMzBJyoyEJDTy+8e2wRi1cAFEm0T0lNuC1WzKpgJDuWwL9oOUvtc6L9GT
	F6pgVwg21uT9z3szArIarKoY1dz5MkDiAUQ7kKKl1krIep8ilLId+T8Dsf7+6pqIkUOIQNm8Sep
	GDC+OxvXyG9As6Gh3VQlR7mvcRkfv4xcZzdfB6H2ZatFRI+SwyvMNYj38Ob/QWFRczByto8M8Ki
	PgYR8nIg8+QUsNwWAGBuftZCjb0q1NULrXxe1LY8uBSzrCUsY6oC67Db8Vaa0Kc+k20toLazt9K
	zxvDdDFZwoCGEqBHpH9X1xhSZcGRYp4Zy9VtiJY0DfEfN4HN4IGKpKW456ZG7GT4Cfi22VSmldE
	27Es/Ftz+uWGTkG692su3u4o/Y4+6TcMpn2DLL5m1/X09AAMxf01vmgaQuDJFJ0
X-Received: by 2002:a05:6808:1919:b0:4f4:4de8:9376 with SMTP id 5614622812f47-57f93e5ec75mr5029097b6e.54.1796880658092;
        Wed, 09 Dec 2026 21:30:58 -0800 (PST)
Received: from [172.17.0.2] ([52.154.132.119])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc185esm3314028b6e.2.2026.12.09.21.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:30:57 -0800 (PST)
Message-ID: <6b1a3911.e40e7ce8.185e38.5898@mx.google.com>
Date: Wed, 09 Dec 2026 21:30:57 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8308185340203827591=="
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
To: linux-bluetooth@vger.kernel.org, axboe@kernel.dk
Subject: RE: tty: support IOCB_NOWAIT for reads and writes
In-Reply-To: <20261209-nowait-tty-v2-1-7a3d24c4a141@kernel.dk>
References: <20261209-nowait-tty-v2-1-7a3d24c4a141@kernel.dk>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8308185340203827591==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1237373/

---Test result---

Test Summary:
CheckPatch                    PASS      4.96 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.54 seconds
SubjectPrefix                 FAIL      0.19 seconds
BuildKernel                   PASS      25.46 seconds
CheckAllWarning               PASS      28.22 seconds
CheckSparse                   PASS      30.09 seconds
BuildKernel32                 PASS      24.46 seconds
CheckKernelLLVM               PASS      25.97 seconds
TestRunnerSetup               PASS      572.03 seconds
TestRunner_l2cap-tester       PASS      16.43 seconds
TestRunner_iso-tester         PASS      12.01 seconds
TestRunner_bnep-tester        PASS      2.95 seconds
TestRunner_mgmt-tester        PASS      85.96 seconds
TestRunner_rfcomm-tester      PASS      4.21 seconds
TestRunner_sco-tester         PASS      5.24 seconds
TestRunner_ioctl-tester       PASS      4.32 seconds
TestRunner_mesh-tester        PASS      4.24 seconds
TestRunner_smp-tester         PASS      4.11 seconds
TestRunner_userchan-tester    PASS      2.97 seconds
TestRunner_6lowpan-tester     PASS      4.21 seconds
IncrementalBuild              PASS      25.74 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1327

---
Regards,
Linux Bluetooth


--===============8308185340203827591==--
