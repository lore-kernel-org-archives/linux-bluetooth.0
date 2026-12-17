Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540164;
	b=ZUsicBaqvbx+8O4oFAs04aedGNG6n4SZ76wegfJD9bTt+6z7Xae2YZ8GKl2dP6ECBur4
	 36IjtCmJyAZta6ExGS7bbCzxls7Yc96iF//dF6JwwvZWT1aa6FzckVBP/4dFfle48Hiix
	 yC3iTfywStXt/2CCIWwCbZ6N+5CqDOYmPuAtyFCcu0koYfYUuSp+ThyUoT65LWxQulWdF
	 +7fCuOSZNkxGH5BfarjLK2QnhBikx1oYYaEaw/fWjvPoP2zRWT37p5jEcpOa9LQVVYRFp
	 r+a7NFCOP4MefgEE5CbxSF+GXmKEphPk2skTBL61UuUQcy1JFTcFovMsnktO/+lsATw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=+lbZ2lYhU0hd4FMgJNhkZr9Jcpaukt4rir+ytKQR2ZA=;
	b=hfrUJAqOtLLof0XmVnxDomUfrmhPM6zgbCfKIHfdiHPFmSByXAAmVXBsFBkEhT4Pvvck
	 DSa831r1SALjj59SqhZxmRoKVJ8mk9FvHTSU518CUxfc0ibxi5UJrcFFWHcUgysXCIljD
	 nlvsH7+p2o18ktwYHD2d2gxosCcXEQoA2ASs4s0sS2lq2Y2dgcna9PKnC49MYEdriIGwb
	 ywVBJv0+22vGHWq3t65Vo6iApXl17KsNL/SVtBwlE/RDmiO/0PwwpBQh5CbxBXJ/UhBmI
	 ls+39KEab9R+jp3vd17EVikKE2O+JMPxAzAYXcoPWryI/OKGutqxcEfD6hKaW9PmR4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epEiXS6t;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17F6606A33F
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 20:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A17F6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epEiXS6t
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-49429181ce9so730165fac.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 12:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540162; x=1798144962; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+lbZ2lYhU0hd4FMgJNhkZr9Jcpaukt4rir+ytKQR2ZA=;
        b=epEiXS6taGBxC3HSmnBu/aS9O/1uG8HoOHPysybBLkKTsgQ61GPEgveyvVg7qR3ZBt
         SQi1sZr1ebN1KhhsZBhhM0zOQP3IIY6Xb0NGad4dRBPQkoxqSd2NkA8LIaQl0h/Obzs+
         8tMlQ8e/XpAaEuvwfrBPYRLi5p5Xh2FznrW3cDKs5fIc9HyAAy1x7Pu5v/H3QRWnUpAt
         9qfTEPcfgtR+4CXrkrGtgJa54+0zjrQtU7Vm6CqlT1Ky/EyEjMuL0JqAXE2922nO1vQK
         WcCeVqiHhCzKq50YgvnwAH1fzz+nUrMbvAJWd91txi5RmNkNhQo0NF1az2FmckPkXHva
         pWjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540162; x=1798144962;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+lbZ2lYhU0hd4FMgJNhkZr9Jcpaukt4rir+ytKQR2ZA=;
        b=bSPu2AklhiwL3aQSiQae4CqtCpzzkLWQmwn/7UB7Vf8nx7NiY8CHnM3PmFrqOtK6oq
         Rjw1UP5w2qTr7kwwt4UtO94veC8gmFn6aGxlBqHxhfQXy7H+b8pw4j8Fta42B99uEr+r
         lEDCOfUyn5eRxqZpAMkg7V+OikSyMOUVRiGJc0c6AYWYxRyFcmKWDAT/yuZdg28nZJly
         k2VlTE1zS08uK/vFUG6eu8Le2nPMgHCFD9lwqQjHECK/tcKbJUhwHvEAUNjE4aOHKDbi
         sQYmd8prrB1+aZINiKfMJO1VzMX41KrMK2Vl/OZoVTdNJpXHGDtOd34nyPxZSt8c1wiI
         0hNw==
X-Gm-Message-State: AB4q+uEaKYrDBWYLKldmq/Uz0A4X/FE7o31KBLwOIQSJOifyRsxCx9RQ
	sB7oWPdIWKKLcKvgOaJ69KtHv5WmMvOeulzXnVtY+pdG5OuQu3V59HjRvYxaJQ==
X-Gm-Gg: AZFdTZdZNyBE19tLSDgybziOEheGlBjllnYvoVU/fM3g/+gmZeeIsWZbKT40dwQ9ruf
	6ueD5XvEMmSuqohgRh7o0xJIVDL7gEd/Fdz6tnmNydvuGzdPh3jXfbt/cjd835vRak+jzcREQZA
	aSbJ6jXJWimm/mvuvIbn5aptSfSIWaat5uDRjZ/7yhfFGKfYX3JWZiCG7p+RemGDSfh2n1J8nss
	L6mumckL5iAKdc/SUI3Bitm383phC2hLxQp3SZVxT7t3khvv3xvVXQWTpm3pVxU4STuJTAnKmb5
	cPxLOL2vUFeDqsokZY+11i2WdMwFENp4fj6RTbf4haBkpvLbHuGH+UkaLFkqqZcHU2N3IqmXmkv
	ymSh1MeHwZBfuLc4prJmAYnlXQCKBHc4xlXfdcij9KASEqq5qJnKvhftHMvAmCs/0W4T4WM/Lmn
	5hv6yLQWSUb2Gs/9ZOXM9eBWriC5yDGQWfzOMUEh90VsnA//E7lovajVeTQQeahJRfYQTpdYphi
	AFfzgfCtZqkF7qHyOpzwOm/L9y7dHOe1HGjqOF6Ml308yaJyC/HH6wf0a68uk38PA0tiv1cOHzQ
	8+wHrVw=
X-Received: by 2002:a05:6870:7817:b0:498:f70a:b54e with SMTP id 586e51a60fabf-50c8e0277fcmr2527916fac.43.1797540162533;
        Thu, 17 Dec 2026 12:42:42 -0800 (PST)
Received: from [172.17.0.2] ([20.64.18.123])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-50af7968018sm4219648fac.17.2026.12.17.12.42.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:42:42 -0800 (PST)
Message-ID: <6b244942.c97996f7.2ffc0e.b60d@mx.google.com>
Date: Thu, 17 Dec 2026 12:42:42 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2005210177976633935=="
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
In-Reply-To: <20261217173421.918633-2-luiz.dentz@gmail.com>
References: <20261217173421.918633-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2005210177976633935==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247016/

---Test result---

Test Summary:
CheckPatch                    PASS      7.40 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.15 seconds
GitLint                       FAIL      1.12 seconds
SubjectPrefix                 PASS      0.37 seconds
BuildKernel                   PASS      28.72 seconds
CheckAllWarning               PASS      32.08 seconds
CheckSparse                   PASS      34.20 seconds
BuildKernel32                 PASS      28.37 seconds
CheckKernelLLVM               PASS      30.29 seconds
TestRunnerSetup               PASS      622.27 seconds
TestRunner_l2cap-tester       PASS      16.62 seconds
TestRunner_iso-tester         PASS      12.86 seconds
TestRunner_bnep-tester        PASS      3.30 seconds
TestRunner_mgmt-tester        PASS      87.33 seconds
TestRunner_rfcomm-tester      PASS      4.59 seconds
TestRunner_sco-tester         PASS      5.72 seconds
TestRunner_ioctl-tester       PASS      4.71 seconds
TestRunner_mesh-tester        PASS      4.61 seconds
TestRunner_smp-tester         PASS      4.51 seconds
TestRunner_userchan-tester    PASS      3.34 seconds
TestRunner_6lowpan-tester     PASS      4.52 seconds
IncrementalBuild              PASS      34.13 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v4,4/4] Bluetooth: btintel_pcie: Add KUnit tests for TOP reset recovery

53: B1 Line exceeds max length (86>80): " create mode 100644 Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst"


https://github.com/bluez/bluetooth-next/pull/1407

---
Regards,
Linux Bluetooth


--===============2005210177976633935==--
