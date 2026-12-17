Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539862;
	b=CqaAMbGaZ9WYPT9B6T3mpJ9sqZ3UXsBmswDGaY6eunLJlAl0KZR50WHc+YR+a8+vk0MB
	 HGq/MvNawHRxMvpyz/QsczDjlr5INUh87sftG3Q1mvyCL+yWokYY8UCH//NW+HU97nkOp
	 N1b0U7Lrs3FBFZP+0obx/yRI2OQgBd6YoIkgTlylfvxOA281o6x6XkwBGbmzU/vHwb9jT
	 tIM7shTGvtbitCXqocbglIDSfw4PGqGuRx/Dj9H0um3jg2Q2oce+H2JcN5MQMALxvi0Nn
	 ls71rymPW0+R/ii709rtjkyCUzDFCIlrFCJ0uPXsO6+dTXURD3iPKM1uEA6obFAcICg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=EcsQM0NG7/aYHlXkuTYboQPquCe2JR1ZUxAtAsJNKmA=;
	b=ZCD0dryJMb6ca4gRbgxjDnA0v/sgphyQqyy7/RwNs5nl9YkALN6gJmsdKuyaeWFqhqXm
	 xO561pJKmFVVRBCtMWOZDbZEcLac33l6kACCElg0jW1T5NJRwfDuLi/5+eXtbtvRYqAom
	 d6l56KuBMMf2Ec3GYrAlFhEGIeXUvRBPdQtRlvnLOow4d13Hi5Mf1tYQc6UWuNURcNbLn
	 FZ+7Qb5p8U1PrnONX+v0lpJCj5L0SYGOIQqEojgAOpDETwgC36V27fMBrndkfFu6fz3UV
	 ob9v2RNQVgnYKlUz4mSKZGtvDPyiTaXhOHKt6uOVceh6oTk5p4DzSyRekmwv2QjPKLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VScwy6Hd;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC03A606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 20:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC03A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VScwy6Hd
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93f3c616c84so102032885a.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 12:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797539861; x=1798144661; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EcsQM0NG7/aYHlXkuTYboQPquCe2JR1ZUxAtAsJNKmA=;
        b=VScwy6HdMh8UNlpFbGwooBFkd7NvIkRFvDZTqEkCnGuZlumD5FNyTY1pjj4DnuKXLe
         wmoSg7wRn6S6Fs1at4MoeXO7fG2W4irZBoGBIoxsU3IFD1SRcsZg3T9HtwsF9FNrAcQN
         7QxpsZfDYWwz2DLvZrCCI2KlXAHhuwzixgo7FJWRRpMmlaSfKPZfBAudfMEkJ53Lqza5
         m+YH2v0NvvRtfyL7mKiQFPR55HQgJLwHX7TkFLLt1e+muqrVjhK3B+Sj1LHYnmtm9F+T
         DCnxhrrDI6f+aqlcg1TDZbQ+TAM3FM/cCeX/9LZ74fYl5666nddja++4hS7TkoPcsCbN
         /NIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797539861; x=1798144661;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EcsQM0NG7/aYHlXkuTYboQPquCe2JR1ZUxAtAsJNKmA=;
        b=xIJw372VQuyN5PrOejifBEd67hvgmXg+vjjrJQeCN1hids9S/qGXhIV6ZUBeeiTBCg
         8thGV9M/T8FePBkmnEVOMahc0l4W8+uwLFqZO+XHP+dooZzUJ1Y1ebrehW4BEgyNSC4o
         ZMRnuNVt82gjlivS6Ov4vKnkxUJqLBcd2XHAPyF+3+E6ufA9SmdFffnkrduNXj9iXPlv
         ZL10AFUzfI+W5hlFCElI8ryrjwjBvwiJmfrTViB4RQLaB6zPaOsdD63q8ziMMV75/Ur6
         VXtBryfNSrxWY5GhyDzh09Y9rynimf6G11QerdTwS+Zd2GmPD6N3ur79+gp3VQfTHqtJ
         wWvg==
X-Gm-Message-State: AB4q+uHqv68PHSKFdnoR4QjYl+r3mXkpS3pw8MCo5h0lIj6PHOjxhaKr
	dPHDbg7/JLWwXddSZGSFv+cnn2HZQnNL8Nl4Tz7KK4iozSEmG1T1V/Ox6YTJ5g==
X-Gm-Gg: AZFdTZeTcVswg+irJlPArFKXe15QnI3IAjr+w3GyalpfPasbvHqaDsg1RtAcCUSLrv7
	mpkWnGhUILtpxKzoesrZsmQjFWeVBtgb5cpwx2Puki9GLD3AlkQJw8iVGmMYzyLTG8PM3C9cdVy
	ott3ZJoqb8u0jFqaQetNZ6sKLeZoTOGJPuhNe72MxR6icobfBFkWd/Zj7hLuxHyyZLWsePRf5x/
	bTRBCwgFtHr+NpaGKvHLpZy8etc98AGEQMxWeeUDbUfIc0gPrDhT+2vYZhlQ/0glDc2C7gJ8BcH
	Xh07sL4MYb67mkRQyTTjsu9enQpXe+m+P6joG2LLYEVwyYfsO7AJ4Mcfdmf1l3lV4uQElYmXy2w
	m9lj1rmB++XQqa0Lj7GYi9aajQZBrIWPE2X3/zqINuQORd7HYaviu95Jme2dUB8Ya29hGFeTdzl
	O3NZsVGWzLTQ3vVAxOAqkoZYpKWY01onrmbsX32N9I5Oziq7edmb2vvrT6cX1Nyyu04U+L75MfF
	u8VT44Gc9sxlZF4JSZACkN+HX7QBOZ3HQQVtkQW+Oymh7Q5B67ka63zsfP/g3c7P6LsmpcznlVM
	DfWx0X3b
X-Received: by 2002:a05:620a:5394:10b0:944:12d5:fd45 with SMTP id af79cd13be357-94f131729a7mr416638585a.70.1797539860712;
        Thu, 17 Dec 2026 12:37:40 -0800 (PST)
Received: from [172.17.0.2] ([128.85.146.53])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm447259385a.39.2026.12.17.12.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:37:40 -0800 (PST)
Message-ID: <6b244814.c21a3682.49112.f888@mx.google.com>
Date: Thu, 17 Dec 2026 12:37:40 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4074083631925978473=="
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
To: linux-bluetooth@vger.kernel.org, ajay.k.v@intel.com
Subject: RE: [v2] Bluetooth: btintel_pcie: Retry dbgc buffer allocation at minimum size
In-Reply-To: <20261217183222.7997-1-ajay.k.v@intel.com>
References: <20261217183222.7997-1-ajay.k.v@intel.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4074083631925978473==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247079/

---Test result---

Test Summary:
CheckPatch                    PASS      0.91 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.30 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      23.49 seconds
CheckAllWarning               PASS      26.61 seconds
CheckSparse                   PASS      29.06 seconds
BuildKernel32                 PASS      23.75 seconds
CheckKernelLLVM               PASS      24.67 seconds
TestRunnerSetup               PASS      550.74 seconds
IncrementalBuild              PASS      23.12 seconds



https://github.com/bluez/bluetooth-next/pull/1408

---
Regards,
Linux Bluetooth


--===============4074083631925978473==--
