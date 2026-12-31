Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746282;
	b=o0VLqLiEy6SnR90/RDaR+Uh95zFC0dPBLwNodbyNrmo7piR7Omp59qhMgn7LEpdIM/ZV
	 xCcms2CfzMrPkOZYEhhvmameGbM6EAHgPt5XTSZIHDqItLJqOBS004wRAvapMFBy9F4Ek
	 EvWJFWIm8mIZSRQokI66D2q86GOiYqN+BFsjk2ZzeybR8ffn/Zjw2Q8sYNuHdJI5V6qLM
	 lWfoLPf1G3XZEsbNIF5m6P0mi9WiCM7LkOtDEWm5ajvTIpcoIado7QbwDf5Be3JaP/kLq
	 cJVd5N/Qiiiyau66MDljQ4gBZ4s0d0nrfuTnH/mQTOotxi1jV/SoWG38+dVuVKHbgjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=YVdZtGOiEfj5dgxBYB9R/kTkXd3/fAt29XRQNpQALVA=;
	b=jiUjzOG7mMuUgBYqfJdxiet4pxMiJgNIYGdTLUo/JJDu2Hk3RATIFmbB18AyFLbHl/TR
	 0OWz/Z9cpMfFk4dObs70LacJU0/CEuThf3oRg9xC93Z2hfMScnGChx3JEi2FXhRMHsYFU
	 phUTqD7JTK0012GCZqw19W0iI7WlYW/kjyqbU1OIpBkQpIUMRjnHFgwoHrV0Z1ZLtaWX4
	 ntyhEnZGa1t+Y7HTblVS6bhr9yxh8JXfqxrintF8UeY/p644ViDWTVhpqH4VEk43FtuKx
	 Tsmu3DS+ELtrWlxe5bE6PTywofXvPKLGBvwgTEXwZay7+F15v6TunLzLQhE/KznezBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSGkm2PC;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6623C606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 19:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6623C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSGkm2PC
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-6b1afdf5196so3165788eaf.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 11:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746281; x=1799351081; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YVdZtGOiEfj5dgxBYB9R/kTkXd3/fAt29XRQNpQALVA=;
        b=kSGkm2PCarL7i0t30U2Y4mKlV41+iIJ8GKS72VLtTy3TZJUwNZ/ZeNnjd88sNFduck
         9KM9FYVeIkl+jAL0VOhHm1LqIiBqaU2ES/g39WhfmVhgV3n8d9tEHZG04FsaYKw+xKFC
         00AiEurGUEyHtfXRvqID+VZTTqLYwjQJYkz71tprqJ82Nad9iitDoU+/IXoNVfeJvi86
         jM9ML0EK4zyKdYL1aJNeD837sT5MH1gtG5QZ1Xs6XKgcHCbfUk1m8gBe2jFDcKXtszYV
         hfjMVEQr1WXp+VC2XGE5fmg4Pm4tQTIauUkvHpFshMtUPP6yY9h46/cIleFT+NSq5JkT
         x1zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746281; x=1799351081;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YVdZtGOiEfj5dgxBYB9R/kTkXd3/fAt29XRQNpQALVA=;
        b=oFOpWE4x4PBU/hzu32Vce9JnNYH7Kbw5lrGMBwdaTJ3qU0Pyt+q37m7GOo7cYzdHiL
         sNBf98jY2RpUosKhdGAjq2G+v0R2FDb/1g61R68StdihFHXoZdy1WnEnWdMBCejg0MAc
         4jLSLxik7w19OV2TIpy7Y+UFB+6i2jK4bmWkIm8Ph0vzY7G77apte4APk7lfreiHUlOp
         snXdxYhwx4JXK09x5nn6a9t5n7PlL5h1uq3sfxtoXEftQWVv59ed0ZSHdGw+0zkB04ld
         vDbgjU1cPG/8nZ8g+pTcELUcOKvUK11v5sTrCs4u2nvwSiPpwOKjp6abKD//W2qCyMBz
         RkrQ==
X-Gm-Message-State: AB4q+uHKPRaClVPzK2MpWs2UwqxJj1GgNJ4ktGtJm02QhpnGoVsnhRsb
	DLXI6FrhOpKZW6WD+wySeL+HWm2X14M3hZNAB0Xi0axLNiRyStCk+dqf2/pSlQ==
X-Gm-Gg: AZFdTZeVhi3wNf54ZUx+AoUs1PPnCxYWLXV238d/akuxABJP+uwT1eWt+QPpomOqDlQ
	hUeLqRGUqmatkAW6N2u864cKZrMv3/AeTSu8DfWuSaGkUVM2ibOhp3N1oSV2hfgHyEujWGt6nI8
	eKXbFppUkLKoKRQOiBDakszByEDjyf9XIJCr96AjDdNOCH62qPiucY0bYI/xORGby9L+uSRFstt
	UHx6xQqdBYCoitPwDXmluOX5qydndPF99YgrqfHQfXgOn9X0i6agrr6zMcM/l+91RmASY0QhBBE
	lA2OMJCYJCGKiniDKAITqfUTMwEHpS1ISvNGEbx4q9pt6oLG+qPicGuGgTeeGpaKKvk3SV5E0g1
	VeQwfSd5NT5I2EEbLpnH+lHbBf4Lic9qXmrEQzuXR9gX9l7ygPJXj19FdnDYZzs+tbljcqxm1k9
	EV2EwZv/ueHGKL7o7/nOb06fTAzeePlDDc7qopxu64T2gVp+3GkpnVAeoOkfgCIhZUwRTFr87Kr
	opxkyNC8hb9FOD00pg2f9mgj22S1GRSdA4r2g6WtPb930xQ7oJOW3Kr5FahJka+B/rElGqG1Qw5
	QY9B34rLHmmbxuJHKuw23GBQtwvp
X-Received: by 2002:a05:6820:2214:b0:746:95f7:4cb9 with SMTP id 006d021491bc7-74695f74e0fmr16919830eaf.11.1798746281299;
        Thu, 31 Dec 2026 11:44:41 -0800 (PST)
Received: from [172.17.0.2] ([20.64.58.166])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665745946fsm33982915a34.14.2026.12.31.11.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:44:40 -0800 (PST)
Message-ID: <6b36b0a8.a1924557.54f7a.1c4e@mx.google.com>
Date: Thu, 31 Dec 2026 11:44:40 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0259627331204620379=="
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
To: linux-bluetooth@vger.kernel.org, junlin_0118@163.com
Subject: RE: [v2] Bluetooth: hci_sync: serialize req_status, req_result and req_rsp
In-Reply-To: <20261231121049.2952224-1-junlin_0118@163.com>
References: <20261231121049.2952224-1-junlin_0118@163.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0259627331204620379==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257809/

---Test result---

Test Summary:
CheckPatch                    PASS      0.57 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.27 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      21.14 seconds
CheckAllWarning               PASS      23.64 seconds
CheckSparse                   PASS      26.24 seconds
BuildKernel32                 PASS      21.46 seconds
CheckKernelLLVM               PASS      22.01 seconds
TestRunnerSetup               PASS      478.29 seconds
TestRunner_l2cap-tester       PASS      15.56 seconds
TestRunner_iso-tester         PASS      15.17 seconds
TestRunner_bnep-tester        PASS      2.88 seconds
TestRunner_mgmt-tester        PASS      83.60 seconds
TestRunner_rfcomm-tester      PASS      4.06 seconds
TestRunner_sco-tester         PASS      5.00 seconds
TestRunner_ioctl-tester       PASS      4.12 seconds
TestRunner_mesh-tester        PASS      4.02 seconds
TestRunner_smp-tester         PASS      3.95 seconds
TestRunner_userchan-tester    PASS      2.82 seconds
TestRunner_6lowpan-tester     PASS      4.01 seconds
IncrementalBuild              PASS      20.14 seconds



https://github.com/bluez/bluetooth-next/pull/1485

---
Regards,
Linux Bluetooth


--===============0259627331204620379==--
