Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715306;
	b=koUozUOUIudHVNbVKtSkSm+dqU2gwlS0X75eSGR96sbXLEnzZgc+WUe3oGkjJBR0Mevi
	 CSG6bQIbBeUBteqjU14BjLBmQpsIX3zej3gaGotlfrq/SKXhat0KASUIQVXIhSJr32Igl
	 7V1EgT0/DbE2DkX4XfHixERTpMOd1eQWZ/SKRu/+Dqqzx7fxLGpMfh2sWud7zCpgrNrMP
	 072ZmNVvwWQ60a/oa7MDVIcv/wvaEYsgtmp/aIVLKt0Zmi4TAH9z1Cuh8LgNqpMWSdYoj
	 pGzYY8xBNy6gGls8pYhO7J3QSAYGPv6UWm3aarJjxkpnP5t0zBfR2SKJbjiLvHeTmXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=iI2aaF+BvQrU8U9PlV62MdRFDqZGt12T1aYIc7zztKo=;
	b=uwo3+CsI0LdQcVeXX+nI7gNi548FcN6OSa6oXMcV8terOskVeyYdmNQLDTRt+NqdFIxH
	 Du03vlpig1LISu8140FUgIvAmrxbruZVOPbK6f9zLw2AqMxVqNo4rgkSTFojt4RP6+23a
	 ydhAehkHUvoPRKYI/4ZWpXP0D1IMU6tQW/4diLZCFa+5u0zfuHbXOXAnyNVtCoVt0nu92
	 DoYrR/GEkqSLafQ1EU0BaS0cQIrdMAogSHz3uiawZwQ2url5+RzJUR+Fp7wNZZJSZKnso
	 T6ba4hti3+09pcMYjp8i5FB8Ey4GO0XakckMAiLTFHbMWqNRSklG9hmT0F6A4AlddwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBp5t77J;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DD7606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 21:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60DD7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBp5t77J
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso1865481eaf.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 13:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715305; x=1798320105; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iI2aaF+BvQrU8U9PlV62MdRFDqZGt12T1aYIc7zztKo=;
        b=GBp5t77JRimTeasVNarWtrw0D3nPLfrTxFKo5Tt2IVgT/iQwpgngXJretW1dQEqiQP
         VrYZhj3afZfNq64RJaHvK7orRLUPGV9165ZIqS69TzOOkfZB3r7C6b8t5iG7bdnbpkiD
         4qHatRQj2JDaCO8jAuX3Ydhkrr9ZONKDP8qAsmm85L1PZX77R8nSlMa2zp5jXaGFlhR8
         DvbgAmWrHQCQKKG7bVQp9wYEOiM2RnS7DAdZ8c347FOIW8wVOk0WHvqwikYf29MMswDI
         gXH2Qj3Hv7bSW+BzEzl0U1pn6mV7Or7QxyhNLO+2VeX2r9mLscNkCHePvcXMlsDjCloj
         XOEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715305; x=1798320105;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iI2aaF+BvQrU8U9PlV62MdRFDqZGt12T1aYIc7zztKo=;
        b=CryhgE7/vHw+RYLUob0BTj1APlTR9WLb7wt6i0Km+o97BDmMTZAIHLtQPv+wuHmepx
         NFf5hp3e1nwr8dpLV5syyXngWhafB03+hqCHXpX78K1ADBgv8EiPDNxh7HF9JKnz35oT
         3noJk29Bs7D6jIlKbibbHhBZ4CIDi1t/PC7qiXVnEjWgcGV3OlmsxiKLQceANxUXW1rB
         Yhhjt8ZsDVB+bRmOy+nWBpFetowBHYedytbONfr5DgcRWy2zin2KPmfWRRjP8QXvMds4
         /3DH4pm1yHYXwDYIuHlCWpFuucx0q+gQP6/jli0V8UoYx9RPBE9zz44pJYizm9h0FQU3
         fnDQ==
X-Gm-Message-State: AB4q+uFEuoHqe7AdWcqpu4XB34EHpb6UAP66EuvxUPcIYJzXUiWis0pD
	NRACe8BPFXJs1ArdpGkeKELOEvVZJzC1x+0yv7bfQOGVu4MOcu6TIpW2KswoXRwcKMg=
X-Gm-Gg: AZFdTZeUH6GLWzPEg9Bd8q3uCK+n2MLIQtx/Tabig+T02RhmcE/95AZQBTfb8ekQBM+
	C8SegMRkOkB2F85Tvp3jQQ1v4M05euhvgWGeH5hmAqRaOFlJg8sN34eaczlihy1LM8bj6BrTtPa
	4Qt86USym8CEfztw1LuBpkLQyKtdnMKB0v++UUFq2NDg4uJQDWoSy+fXCZ0mHMNuO/Y4xq3TvS7
	P9hFSnAVZzGTCqj2hKV7beULNRTSKTWro46E81Nxg/DX0l0jyKaew+ZEHqrEucYMgx2hQ8QnWvt
	KMa4nNjFnIIBbAYOzaMarFQdYd9MMH7o3UNCft3IWM5VZnKUM4vZDJD6JQcTTtkpR8hDPcxNkC5
	wnEicxzTj5pyzDfSCCu+WqYmSFM/Ja2726eo5pjhWIFBne1XsuJIaNM3nivKsR1lPSR93UyOHr5
	vGdF8bBg1qFHlV+fagGkz3eXBziXNiOhYWBWLiFw+oMsokNMmHSHXOeREvr/fIBF2OKOqI6gkfK
	VQWmNk1zEBtu1oMdgoFXa6bPcb0YI6kX1rrVDHqCEnKR6mhkBXr1G3t1KsHjZ+d49AVABszfalI
	7BEbslT0yw==
X-Received: by 2002:a05:6820:161e:b0:726:5041:d805 with SMTP id 006d021491bc7-72ecb7cba81mr1955678eaf.47.1797715305325;
        Sat, 19 Dec 2026 13:21:45 -0800 (PST)
Received: from [172.17.0.2] ([20.118.252.208])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm1469197a34.23.2026.12.19.13.21.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:21:44 -0800 (PST)
Message-ID: <6b26f568.aa8c0e54.50f72.0882@mx.google.com>
Date: Sat, 19 Dec 2026 13:21:44 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3332268848759842005=="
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
To: linux-bluetooth@vger.kernel.org, ahmetbilalyazicioglu@gmail.com
Subject: RE: Bluetooth: btusb: restore tx_in_flight on submission failure
In-Reply-To: <20261219204610.88380-1-ahmetbilalyazicioglu@gmail.com>
References: <20261219204610.88380-1-ahmetbilalyazicioglu@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3332268848759842005==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1249068/

---Test result---

Test Summary:
CheckPatch                    PASS      0.62 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.28 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      23.25 seconds
CheckAllWarning               PASS      26.44 seconds
CheckSparse                   PASS      27.99 seconds
BuildKernel32                 PASS      23.31 seconds
CheckKernelLLVM               PASS      24.76 seconds
TestRunnerSetup               PASS      548.58 seconds
IncrementalBuild              PASS      21.55 seconds



https://github.com/bluez/bluetooth-next/pull/1422

---
Regards,
Linux Bluetooth


--===============3332268848759842005==--
