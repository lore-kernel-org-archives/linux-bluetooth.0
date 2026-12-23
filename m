Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046577;
	b=EjRxxcQRm6mPhgIb6rg97jnTB717VRJQbj3O69WKhqgh2yftyoDUoHSfNh8l9GAPUZxH
	 ixAXjN/yWdScCwPJ3lRDfWDbQNCHvRNarspYWmkWx2JaHHXig2l6KGC/luItqJV510ljL
	 q3JsIF4noSjdKoiPda94ML7P90r2Y1PKpm3R73F0qihTiZKz4gaABPfdwOhB7hBq2a6+e
	 iNFDe8h7gMYR9hfQDL9fTStqF9ac6pwpxIE7qROusQGLtFMJm/PRl2OU+oh6gdi3ABjy3
	 trO1s8MqrBBI/ujAQqWPh7oOWtHA8Ue/UoDLTc5gnKMxpULz7/hkHzHcc4LV/fdt6jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=C1FS+m01q4/6FPWlw9e0Q/haLAyuGsHJzv/8QZmV8lU=;
	b=I6cfLMdGvfcmNZML2tOwCFpzjQChJ1fIZLoJ9Hz40qE8wkYN2/yO+hrQ+XUrAEXq90Re
	 2WnV9T2AYluLyJcfE+uieZE+Z4ugaKA6flV2CLl3vi0FgLmJfTrj1K23pT0nFNT76y51U
	 21Jb16Qt++N7xk1V24dwt1igG6RGJ512SRBX0QY0wgYvGIZfJo74mqz3fboaTRJEa3Mm7
	 aBA/pPqaAK7BfHmfImN63S4/lASWvoewIDOYCOsS+0B7uBU+y9TQfHsq81fKdGmgysmF6
	 JQ07tIA6SssOPotrVPpz3olhnAhL9K09V1DKKE3kJEHurhXdy2viIoYsG8E/yHna1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRMMYlYC;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50401606A681
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 17:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50401606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRMMYlYC
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-720bbdbdbd2so699437eaf.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 09:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046576; x=1798651376; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C1FS+m01q4/6FPWlw9e0Q/haLAyuGsHJzv/8QZmV8lU=;
        b=ZRMMYlYCQnb6BgtzJ2g+9DFeljrmzMqFfjMT0rwO4fj4Lo6wQFC/m9v7d4tJSNEkW6
         LITosRCAuZJTO/xh5bJCcCJTd9B1+CRGTrl3yea7+ySPpWrJbkpVUF1xFNfkiU5HQiY1
         yB1moiBWkksLnDbC7XdMtLVf+12gL2SAmo67YZa/bCcPZeMQ39x3O8RBnvdAAtu0kB2c
         VD1Gv0TKZBLRJ5v4V3lEyaBEcsNN84Pw6qqmPx2RP3bJIb0bZn9dyhpRkP/YYVTekYyO
         olfsnfhZI1H4eU7RD5/4JkTUpmCfi+r3XA+iU3igFmKqPbyOr6aQEuHX7KLl3ZBS92JM
         untA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046576; x=1798651376;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C1FS+m01q4/6FPWlw9e0Q/haLAyuGsHJzv/8QZmV8lU=;
        b=0x0dcPfG9+jG0sYJdADTRva8BwV18OV3426h0G+AJbipfJdEZb+dp4HXkMejsXKPcn
         cubc0KsFssAqQC6YhJbfjWyq15IHaxakO1UFhJGAiPw+kBziV4hHub62UGOLc539qOZy
         6hor9e8wYMEkvpmdNxGZPc1iOg3Lx9f6md2Ww0H/Had/T0En8ahG4LwABlPJsyPxX34B
         R5POEkU845BG9OIAKKCgFbPJ985IlCt5zrPJ90icGY37T5snFmW7QbeOuAxuBE5g7G8n
         YINkRr5htaHWblENyxt3SA2/MTkWHf9JNSQT0fXh3i1rf4w2i5/vpchnIjwdU+Q4VMJB
         bYnQ==
X-Gm-Message-State: AB4q+uFfFQid2NVt0bF80qai6/KDmEBB0mjlfmMSBAy80gT1EFnRXhDB
	FKi8DwOeSBgQgbjIwUM2nSAgJq7KV4Tl6qLOAwxAqiiLP0gkhyHRZ5fz2L/w5A==
X-Gm-Gg: AZFdTZdX2kaGJBaoOcmfzvwQBilIAUaT2erujuGyLcUba1NtRXv8aqNfCXPDPXVHbJ9
	LN+70LVdH0ixFitBIo/KYELtEksxpvANI77awy/cK4g7YbVnQeLj72qA6a3xl+tXwDsKF8p2TvJ
	su07c+ktCQ6dqIv5npPibplv87wMGpTss4F4EqdKt/SCG8cpAm6AVQbfrB2yr81XhnJAJoPdbM4
	CX33qYCoPo8mMJOqJUTltMtlQAEPynVcN1Zvt8+PomD0Q7GioRkS/ln3x9E2yuZjLSJuFa/TdJo
	0XIGqTTVZhY2tH/jk4IDdefRIctsFHY5/Zsm/e/Kv04KNyaHsEVQP4Ryeo9GobAgoanta+AjkRy
	VigP4AHHelSZuVzm2Pjl8iU90wBlx++4xJO/sHQboad1/lXxlRXNLV8VEvWjDiVmhEPgOb0RpoC
	TE4e/ndVe3y/Mv6LDEoFdbBPJHkDykFd/dF8p/Renvwk+MHISO9lsPPbvHS87m0VaTzDaR3T2DL
	SsSaVodJt/8XqEfbsoqj++IqlHJ8YF/b2IihN2DHbNiH9giOcg/Zj5Ch3aYUN/1GtCzsqIo/FB6
	iIKifyIy1w==
X-Received: by 2002:a05:6820:16a9:b0:71b:845a:3383 with SMTP id 006d021491bc7-73ac71135b9mr4671071eaf.52.1798046576183;
        Wed, 23 Dec 2026 09:22:56 -0800 (PST)
Received: from [172.17.0.2] ([172.134.221.16])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm7917567eaf.8.2026.12.23.09.22.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:22:55 -0800 (PST)
Message-ID: <6b2c036f.2589eed3.505ef.68ca@mx.google.com>
Date: Wed, 23 Dec 2026 09:22:55 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0870899196923227556=="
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
To: linux-bluetooth@vger.kernel.org, zong.carry@gmail.com
Subject: RE: [bluetooth-next] Bluetooth: L2CAP: serialize LE flowctl tx_q and tx_credits
In-Reply-To: <20261223161417.2826407-1-zong.carry@gmail.com>
References: <20261223161417.2826407-1-zong.carry@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0870899196923227556==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1252433/

---Test result---

Test Summary:
CheckPatch                    PASS      0.57 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.27 seconds
SubjectPrefix                 PASS      0.10 seconds
BuildKernel                   PASS      20.17 seconds
CheckAllWarning               PASS      24.17 seconds
CheckSparse                   PASS      25.83 seconds
BuildKernel32                 PASS      20.85 seconds
CheckKernelLLVM               PASS      20.77 seconds
TestRunnerSetup               PASS      475.93 seconds
TestRunner_l2cap-tester       PASS      15.77 seconds
IncrementalBuild              PASS      19.40 seconds



https://github.com/bluez/bluetooth-next/pull/1437

---
Regards,
Linux Bluetooth


--===============0870899196923227556==--
