Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049190;
	b=VHTPbrKrXPbEpLTfWfXxJspYt33rvvNZMx4eLKTF99XfwPrhwVmJlJhtC0cnDDpbEkax
	 iKOcLL0vol4z+L6q5+CJOT0neqRo+UhGWmhHSOh9+BQ4dBr8M/4DEJBLpgd3TA8Qzd+hP
	 JtNrZjq0v5vlAP7TFEX3iThM/smX+b6eo6abwf8PO52KhDKwnyNfnBFtyx6lEGS4FqLFJ
	 92o104U0oROtw9gQrtAh3RIzx+kb2FePlZQAV8ljxo3FBuwJGkFMh4k/cs4fAGm4VOccv
	 Gp2b23N8Gbshv0Tk8un75R5+5ZcwJXItC4uszVP9dprfATNJK0SrifuD5ijNuEWBHnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=jWwm3obiLKUlWNgiYJelptmbpfzEWhgUQ8bsM0018Eo=;
	b=DiDCa7TiXEWLRrk7HnRq7x03xwqPYDXodjmHsLO5XPDi1IQN4j2+9pG5Wx7Gl6xPGRLO
	 aVb22LCopgCG/EH9vXCSWOhwYoIdePwU0hu9W21rSKcWAJfsImzjbyyWmsnWXPte28MQI
	 I8wM6kD8DS6UjAWx08heIQKwIaCGCMHyT7vS9UCDvkcxgTdTZJnXnOoUHoF399X1r9FT3
	 EuTwOFWEvy2j0fTmlHbTN1lhSASvElJ+XglnJejHRfCRB+dA5uLd1C01zP0P+AtL2Yokw
	 K2Zk+oDVpQQZLZPdEEXxJHTzBTMikNyM/bVDhxAdAU04JE+9gryRvwTKHBRosKcqWlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9B8zmUf;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1272F606A327
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 04:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1272F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9B8zmUf
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-91c847584b8so12981416d6.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 20:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797049189; x=1797653989; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jWwm3obiLKUlWNgiYJelptmbpfzEWhgUQ8bsM0018Eo=;
        b=b9B8zmUfL7BWTxe0dAwSHHLVBgIFlghzJZhpmnrWoX/YTt3cSgrBAX92C/7JQr6Ccb
         IzXzZA5BailsqN1czT24mpMdxKnxnj4YFsK0E9qKwSMKnitvUktF6p6p5J8WgZze+YVw
         8pDPNKTOeF7UwXJqGloh/qlHZWlXoqgZQEGkzL87k0CIzQpte5yHMrcBEeJSOR41e9W7
         5UYI4fHKaieLIWf+BsRiaawR+fz5KElazwnA4ZhiutJUU/zp0RJwGUTdCXzcZChdEjrZ
         2jpDmu+sinQxmGtlXDW6ytvme9vxXmqIwMSu2rS6+hykOmWuiXtqU9OY0As6bbcKKGMC
         cjBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049189; x=1797653989;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jWwm3obiLKUlWNgiYJelptmbpfzEWhgUQ8bsM0018Eo=;
        b=T7z9A3rQphW/OnnmWpVgwCQnHJqJOLhjma3haiOKQoUhlIlFYapszQs+piSRl03lGS
         /PcwfZD5zso7xXVF2zxVaYhifAVQDDsEoIwo4kSvmXktUgHiba7ylrqugmAH1mKbU+9I
         FtM7dbHyWrMLA/cplx8k9C54FWoBuMFFmjmSbOg0j47aCtDsAu/EiHWIdm8OV4rRzXtC
         PdFjqzYRbOU9+pL0OVWsxflYPXo0PvORvIO79gYlxBUirWroNn7JYwpWZQKgNdUVwq/M
         5yZ08vo7nSSzDvWksbNVGPozSss6cD3Eh4zW6mLcBL13MbLggkRRnb/txY2mQHY2Khe6
         rKvA==
X-Gm-Message-State: AB4q+uEGVd+8vI6xS4x0OBwhfKJy3csfoks82JYFTsWl0sPwDV7ycRTF
	ICK8G9Xrlxv+89nA6CdcFDseV0+LiJyG0AuwIWKlfV+RYjGhMyJ5HrVJJd2rndnd
X-Gm-Gg: AZFdTZcwUfKICS0Tv1i2TI+0lwIl55JHDbBc7zIrfVi8rVnFqfnVizn4JNozdrkm62H
	bwCCHaNL9nIivkHF1Nrtc7n5meeMS//Dq2/kfASC3JupZ1wVs8ilBHmvVk2VFFTaXKCmqeFP8WP
	Ld+88zL9vlLS6em/LiMH1dBlXuUmX0uIo3wNoF3CIVsD+lLauC4fjo3s6jjzx/sBDC4g4xl8d2f
	Vb+82GV5FKl7yFaK+8rotFSFHZb3ugmNI6heJthPk6MBvn02Iiey/pLLkcSbzWgRUVHqRDW90qX
	W6w7lQclWaHWYaEKkjahbYA36MzS/wQOOV+/YfA8UHeGGqFlvwl7h0N0r9tNdsITs5/0yfJKD6C
	YWOAK25CWC+s54Mzk8aseQPRLP27Sv3m5MtygT5jSegqit7fF6rStV7iBKBpplHbkPzTI+s6eWS
	ypMy9dg0upZXEgcM6bYwKmKFgu7Un+lnMQ8/fVHw55kXuopIA8dCJFJwQLcMxz4iAtVhyyhD4xU
	HnVosSACK3nwh0gtUBh0QpAcUcafHUoLRDAY9N2pLbkWM3p7FoBNUeUGh5leD0A
X-Received: by 2002:ad4:5aaf:0:b0:923:e2fe:80f8 with SMTP id 6a1803df08f44-923f3e65284mr22528666d6.35.1797049189051;
        Fri, 11 Dec 2026 20:19:49 -0800 (PST)
Received: from [172.17.0.2] ([172.178.119.16])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3e909ffsm36532656d6.13.2026.12.11.20.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:19:48 -0800 (PST)
Message-ID: <6b1ccb64.469c5dfe.601a3.e0f5@mx.google.com>
Date: Fri, 11 Dec 2026 20:19:48 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8153816930570755438=="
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
To: linux-bluetooth@vger.kernel.org, viennaoffh@gmail.com
Subject: RE: [v3] Bluetooth: RFCOMM: release session socket outside lock
In-Reply-To: <179699506306.37408.698730296113658077@gmail.com>
References: <179699506306.37408.698730296113658077@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8153816930570755438==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1239911/

---Test result---

Test Summary:
CheckPatch                    PASS      0.79 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.34 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      32.16 seconds
CheckAllWarning               PASS      36.22 seconds
CheckSparse                   PASS      39.55 seconds
BuildKernel32                 PASS      31.47 seconds
CheckKernelLLVM               PASS      35.23 seconds
TestRunnerSetup               PASS      774.17 seconds
TestRunner_rfcomm-tester      PASS      5.73 seconds
IncrementalBuild              PASS      31.19 seconds



https://github.com/bluez/bluetooth-next/pull/1346

---
Regards,
Linux Bluetooth


--===============8153816930570755438==--
