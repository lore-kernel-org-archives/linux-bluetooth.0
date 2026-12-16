Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394953;
	b=FXrBIYDIIjeRDVbSKBhtsSmqM+stFxLYoVytC7Z4HH8yQbUtMQ29oc94dxRME1jefrI9
	 /2Lrs+AYMw7IRG3mMOtQnP/QMqlbeMUq1XmG0Mq3+qg/d1wfSuS0MNLuO35dK2kN45TIv
	 CrZ/IyN6weMVoMyaHcz7sZXOsVB4squ0hY2qldvDUDNEw/Ch5G9Mp2hZsljdmUQlMUPCZ
	 JJ5bNhzkq4qfNQwRBxLELFPs9TXEDy5Hw81hr2w6RHmIGtLxR7Xm7l6mpC02VCimSFIOv
	 UFzjbO11452OJzgv/1sFNiRnpODtffGy4UqXnw5CiMnN/gE4N+hhONahVvd7Gx3Vk9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=7VYahg/KnbSmWc/V9gCgIB5uEWRvjQbzSeecxXTD84w=;
	b=eKRXqhAcDyc+blCd1nB3cmG+gmNcQhIMLGdT4lHbX4aLZSifgDkKBVj9jStzIHI+lniz
	 4cm6Jz/UF4UZidMUOe3Y6MgSJKCGPT7H0Wke29J8hfXgk1b6kZHD/+aG53IGG7KFH033A
	 APZAcGmq4RBliMcJXPmLz//W7ZritVKABtN0NIZuq+EYOrgMhlX1ot/qSqVp0Eq4+5Y8W
	 +IH9zsDJ5jC3U3w6j9Z/P0kdEZiCl7TIrRXls5jC1MNAJTTWHxhWT0vlqiEpJ6goo/cmP
	 Op7yaouBKrPFS6Y8zqp1zPUz1fj7z6nblGWS5xRR8LENAHcVCvSNOclJcULo7vRPZIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1yWVCXT;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00333606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 04:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00333606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1yWVCXT
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so774646a91.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 20:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797394952; x=1797999752; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7VYahg/KnbSmWc/V9gCgIB5uEWRvjQbzSeecxXTD84w=;
        b=I1yWVCXTAazc93sQ4bSjsdSVt0pHGqDTG4lC2PWm7GkTcd5qdUlM8mgyFls1yTrrfI
         HKel6Zk9tozRncagPf8MweydVdtTRFWJKNbFCJh81tujbF/jAy/Qzqz+xt2R6sZe8swv
         1/hRFoArSDE1ggB4LNV01a8FcuIjXdLoauXh8yucu4kUKfHC9g+BNiFdKAKjtDZB5fRQ
         bIYhWmmRFu8Or94KpueAlh4uCFkDPYV6WtwwHjmm/konXPy7RenKbEyM1VeTW2J0ingR
         fyH7XJY4DFOfN5rEAFseOYhoHTQu6OfIcn5htW8SGon/iXDCzIzL4LSiMBCPv1OACcDz
         xZew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797394952; x=1797999752;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7VYahg/KnbSmWc/V9gCgIB5uEWRvjQbzSeecxXTD84w=;
        b=G8FEqWvFbZWv1GwLRybje9Me1Teneh2kypIT/RAdW4JqXIntRZZ11IzRxiw1+MsNyx
         BIXuEDUY4ImaOm1XzB9I1Fnm7CLJxfccI0H8ct43Zfj72KYtNoNf2DrpsMOs1JygOg2e
         ZlQ7U29+u/VpfICZLtHc4u5rxgSdWaK64u6ls26R911o0jcwqqfpGdEEZnmg1ECQt/rh
         IrhIrcrj0TMxg19TW1XasjrbKfQqe5iWEQV7tavOfpSfY17P5E9NzlzPiU+1t2qztddu
         xqowvwBcqmW6NmdkGzRhardEjRMh5gImTR68IwaKVg+V/I6fhaQHB8U+u6i/dMV3Mftv
         6tEA==
X-Gm-Message-State: AB4q+uEHzJrunTs/R3b7uD1QZqFi7wE3cNG5hJtnEs72JxzfDGE5ckKr
	CSNJ+taMHHddltQeHcf6w8VjjffrO7q3jS+3rVSF2bhIdrXgRPz95Rdg0iRjpw==
X-Gm-Gg: AZFdTZcPgRDE+2iQIUjCu7v49xpcpzzSKuGFQ052k++AlPoFyByE6hRxvQooFpu3nnG
	swAUNKCrjUOfj6SGJzvRlcPjNR4s9ZBIRWAsI1KBxtmy6BNMZaZPLZBQiphTrsBoV/e+5BVzNjs
	YnPjVYACNII8ilv6HoQssxYzGWpvhNf/Kqn0HHpSyZLZpZMvpr4N7ZCLjDlDiTAbFg23SJYyRZj
	8WB7vz7SYnscGYaRPvY2hGyTZin10/Tuw+lQroEkeY+MFtlsNnKUB/fK8uc8L4mJzJMsjZbAOwW
	OyTureb8kxy4cUNjPFyL6rggsZTiwCb+DtEjwNalkFtlsrSjuX+3j1jQGaZQZ/TI30BjaohrTCG
	8Fh+tc6zJRLU0XRgQLBpHp/OS8gP0N7J+81usojBym39z33IJs4vCIIEGJ+UZ7wAPrwnQXd3gKO
	2lglOBgWz+q42YqE9Pj2yh9rsUv7gAqe5+OuWIL4K8+lqsWJJUk0u1AgFfBxFD3/FGgDogYVsvW
	t3bpbTiEoktaIiUMRJsI9T7GBre/plaHTA8jG+twUiRIFt9mqXOIXjwuwT6bHMhBhkZ2gtHTDAi
	grm3sp1x
X-Received: by 2002:a17:90b:3888:b0:3b8:9cbd:355c with SMTP id 98e67ed59e1d1-3b94c9a5716mr818752a91.52.1797394952226;
        Tue, 15 Dec 2026 20:22:32 -0800 (PST)
Received: from [172.17.0.2] ([20.115.213.85])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93488cdccsm7680818a91.0.2026.12.15.20.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:22:31 -0800 (PST)
Message-ID: <6b221207.8505731d.2e1cef.85f2@mx.google.com>
Date: Tue, 15 Dec 2026 20:22:31 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7486840361903932717=="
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
Subject: RE: [v25,1/4] Bluetooth: hci_sync: Wait for RX submissions on failed open
In-Reply-To: <20261215195951.1784582-1-luiz.dentz@gmail.com>
References: <20261215195951.1784582-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7486840361903932717==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1244630/

---Test result---

Test Summary:
CheckPatch                    PASS      3.89 seconds
VerifyFixes                   PASS      0.05 seconds
VerifySignedoff               PASS      0.05 seconds
GitLint                       PASS      0.71 seconds
SubjectPrefix                 PASS      0.21 seconds
BuildKernel                   PASS      23.46 seconds
CheckAllWarning               PASS      26.30 seconds
CheckSparse                   PASS      28.79 seconds
BuildKernel32                 PASS      23.57 seconds
CheckKernelLLVM               PASS      23.99 seconds
TestRunnerSetup               PASS      549.40 seconds
TestRunner_l2cap-tester       PASS      15.69 seconds
TestRunner_iso-tester         PASS      11.42 seconds
TestRunner_bnep-tester        PASS      2.84 seconds
TestRunner_mgmt-tester        PASS      84.30 seconds
TestRunner_rfcomm-tester      PASS      4.07 seconds
TestRunner_sco-tester         PASS      5.27 seconds
TestRunner_ioctl-tester       PASS      4.24 seconds
TestRunner_mesh-tester        PASS      4.10 seconds
TestRunner_smp-tester         PASS      3.97 seconds
TestRunner_userchan-tester    PASS      2.86 seconds
TestRunner_6lowpan-tester     PASS      4.12 seconds
IncrementalBuild              PASS      26.59 seconds



https://github.com/bluez/bluetooth-next/pull/1383

---
Regards,
Linux Bluetooth


--===============7486840361903932717==--
