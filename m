Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690163;
	b=Q80BUOgJ8oO3l4dzZfxM6PH7hhr/xowNj6P5J+h9O0E/+tWsj8g8veEx/a7NOE0oJyTj
	 yNVoQ92Smv0pDF9eVcPu+4sBcAUsNC2LM24TO/WGkVt4hcTKeB4RLrQW5MDCXD2JrUzne
	 x7RAEH6dL1w12G0+Cy4fB8JstrBhy3KwzrjBBnIOUVLrw6V7IvUbyU+GnMpOF1+j1j14b
	 nV80JM3lKESDkX2HCDRZ1UHsJrFgqPz+azHYesOhtjlweVTM4E2OZSQG0Dt+sK4HWeIO0
	 UzSnuxrMO+RnpP1NDTIDOAbzbZj5TyGTQpH+/RW295SpK2eS81eW6IHTKAYXpH1+HgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=8VfS2SP4mAZKTXnsLOXV2TUF5e/pLTitOsh6H+WUSmk=;
	b=exDWCSBK2sRl+5pkboKtwMcjUw/NHQ5sIS8pNtGAmSSQECMnS9KyCnWt6VWfrAErnKYY
	 VR9B15G/Ysj2wt+VHOs0iQkNzTAH57Bf3pr6z4EuasUzyrgmWWTX9kBk8SZiZVTxmEYyW
	 agkPNwG2K61Ds71xvBsoC5OJuSTd8bYWIBKa1Kf9OR35lrDFxVxIuk27Bv9v9dD2qs4dc
	 7ZUd7fiLp/gvvh2UtzSAhMjUoJw548qzM4mZp2K8Z0MM7kn1HpMHM+WJahUHoG7S/WCYD
	 a24875sJqTlLeskFbTNEwt8KjtamKroW/AO1hBDK/vTefMNGI1T0AasvG91jJryOK0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G49gCLui;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511CE606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 14:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 511CE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G49gCLui
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so1316175b3a.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 06:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690163; x=1798294963; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8VfS2SP4mAZKTXnsLOXV2TUF5e/pLTitOsh6H+WUSmk=;
        b=G49gCLui5YTWfY9nWR0NVmGCdNpqAf4RDk9adbHvOXPJXbMW5vsJR8LDq9Mem4MVfP
         0mIKLqKKyQFh/OFkvOse/RUKrVlBe2nuncUNhI9GO2aKDB3G2Vz8hVXIM9xhKs7xLTJQ
         C38ZNbyTFrnyOOO2x7fUqj0zuq5oFCB7ZjdPskC/mXR8Ne4fn6CVbj4PVSgVCQktITz7
         9iSc5EEtV0t6EqlNK35ivjhXIB8eJRgQ3wrsT8bIlZliS/nSYGaZI3WDPwk0yMuDsTJy
         6lFsKi8ACpioCM0k1CqEHrHgDZ2JFJiw5BMI08J+QkaE9JgH8/nNtZK/WLbYQKgnK3tS
         mhug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690163; x=1798294963;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8VfS2SP4mAZKTXnsLOXV2TUF5e/pLTitOsh6H+WUSmk=;
        b=L/GkOfcwFeaAwUbOwlubGYJayGUFxl7XzNpqWDxqOxRWmz0HzLpefAqhRkLR8yTQzS
         FqvATlqB3thmRk2d3YrGWhG2sTyFSN6+is1MoTgPw38RzW8Ui+s83WBNuYdazNW1MdLh
         OUrjbC7pD+vKO41RyzP/d9vjc7epOvNLDOxaQn5sy4sG+Y5fWqyQyH7XqhSNVNO3LrGP
         3nvM2J58AZmEhPUieyjSCjTsOSF67LJ/9IA6JtsIY/EH/2/mxi8AqSRNUclMCN6qDFHP
         1yTxn/8sRCp/KQW6Xr8jt7MmT9/+NyJ8svCKWOTCm9v5+6By1NrTSnP1yw/+UmxegBXR
         9YTg==
X-Gm-Message-State: AB4q+uHhaCZojk5BQeVeHztQVDFFi5b3BiqnXLjqAn3ABnmL+zkKqsS2
	lj8SZUWVxtpFHHYEoJlQxfUkSPAwb9o1Z3Ta364gqnqwFG0sRAiWhDTdKW+hD0rZ
X-Gm-Gg: AZFdTZdxDJ/Zra8I/+33WB+cQqPQzEPt2XSOVpp6nc9yTsNd5i54yNtDYZVd9mh7hHX
	95xw4Mz/8RO+qCvTNNwQkO2Ajx2x4qkdxrybD7G8unRae76HsUEr4eP4SmKXuwvWpieMpENolZD
	+iL11IwgAfatF062+r4sQLpbAYaJAYl0pC+gB3/0jofGojc7SS9khilaPdmUoNnhMO9G3tp1jZO
	sUADneHhnkG3GpvOXCNtNfbwlJm+1UJO2uxR4kBNfXCk3t3eDVd8rLe7i5X2v6jgllw5oTkyqlT
	c5O33aEgSNue1qeetqTgXtJsq+SkIAxBhc0c0IEVDvluLTOwz4h4p8IwsSusmtiJcVbq5SBN6Gw
	8kY6felziIL/0etC9StEQ59nG6cwkpqGxu/fpia0jFaGeIXE2IxMROfqY17SiXdDF+D47Z/KSmE
	Dj02tdGrC6cGPljXgxCxjnBBsUbHlBNx9YYF/dUAIfMJOXYtkLmh0ZRr8VbnWPiRPTZofXnOaDK
	qP/1Li656tGqaYbxOS+ZxLT/OpVPIyOtCcPemTg0lOzrLg55sfHRZ+iTfQ3JAozoBmesYPhR1iY
	NuPQjZN26Vm383qgh3CKTuE7W3YInjXOBgOxQSt0cWfkL+/CsfjDvLMWAoCXVQ==
X-Received: by 2002:a05:6a00:2990:b0:8f2:3e59:6fb7 with SMTP id d2e1a72fcca58-8f24612aa1fmr1454522b3a.51.1797690162556;
        Sat, 19 Dec 2026 06:22:42 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-133.us-west-2.compute.amazonaws.com. [3.42.157.133])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm1427354b3a.52.2026.12.19.06.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:22:42 -0800 (PST)
Message-ID: <6b269332.3ac3389e.293251.a57b@mx.google.com>
Date: Sat, 19 Dec 2026 06:22:42 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5760520834678323749=="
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
To: linux-bluetooth@vger.kernel.org, cochcoder@proton.me
Subject: RE: Live LE interval requests and MT7922 PHY selection
In-Reply-To: <20261219081013.669804-2-cochcoder@proton.me>
References: <20261219081013.669804-2-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5760520834678323749==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1248734/

---Test result---

Test Summary:
CheckPatch                    PASS      1.85 seconds
VerifyFixes                   PASS      0.28 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       FAIL      0.38 seconds
SubjectPrefix                 PASS      0.46 seconds
BuildKernel                   PASS      20.79 seconds
CheckAllWarning               PASS      25.41 seconds
CheckSparse                   WARNING   25.81 seconds
BuildKernel32                 PASS      20.56 seconds
CheckKernelLLVM               PASS      21.39 seconds
TestRunnerSetup               PASS      487.23 seconds
TestRunner_l2cap-tester       PASS      14.51 seconds
TestRunner_iso-tester         PASS      12.74 seconds
TestRunner_bnep-tester        PASS      3.34 seconds
TestRunner_mgmt-tester        PASS      84.39 seconds
TestRunner_rfcomm-tester      PASS      4.43 seconds
TestRunner_sco-tester         PASS      5.46 seconds
TestRunner_ioctl-tester       PASS      4.51 seconds
TestRunner_mesh-tester        PASS      4.49 seconds
TestRunner_smp-tester         PASS      4.34 seconds
TestRunner_userchan-tester    PASS      4.18 seconds
TestRunner_6lowpan-tester     PASS      4.44 seconds
IncrementalBuild              PASS      33.19 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[RFC,v2,1/2] Bluetooth: Add a management command to update the active LE interval

1: T1 Title exceeds max length (81>80): "[RFC,v2,1/2] Bluetooth: Add a management command to update the active LE interval"
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1418

---
Regards,
Linux Bluetooth


--===============5760520834678323749==--
