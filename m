Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648339;
	b=1OjpWLfhLaB9Cg/dlncEE/6W/D8vRL9EeqsDAFC5Iz2UEcYlmHiwGAOCmTQPY/SZUec0
	 BolCbxQm26vZ8nMZDwwbbKmuTcW2mflc9XEvzwbow9LS3ZufazI5vOh/PjOILYesx8jqx
	 GUTIF05j32FxlZiepwGznDpPbFaP+TOI2AsL+XGrNNOYqYpgIwgcdls2xxngMCwgGxPzv
	 Y77vErTH7+7fNRWitRiB3un92xpJUIC/NAznKFVQ7DJji8sOW6ikO3JVMKJn6WVUe8i0u
	 gu4IN6vbxnt0tOMOXNmP1LX57R5XHKpVHmDF3scOnE+eAm5mU3tPB+zvMQTmIC5MW0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=NK9Edqz2Bvn6ZVHq+AYLwmVbkctwbTEByFrALiJOZZU=;
	b=qVaA5dUeZT51Pl16l9Rqofr2AaMtbvF9rxQd8m4sAkZXF33m6ZO5v5BovhGeM/WhYE5p
	 Lq4B18xfyEMCQ5F1PQgRmFFwZGn8nZDh21z8jzXx52nEd3QIe/smpsOEh6GNI/ci1ZzzB
	 WAxRAF4Nc+MGMIqAl+Z6pcIXwQFdyrKrV0q6NIGe1GW4wFqn5cP+8RUxac72zt6HXgZ4W
	 v9t9a1sDTJ/YB+OtoS3Zg2JAuf3kF7/fEXDsBHQAsnTGpuvioETiUuxh9GfE/dYl5TnCB
	 Uxrm7r+VhBgdphLMHaXGZVu0mtYDbU3S54MYo+pjugAxrwSfCKU2ebU98FFMCWIA8ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvrHsKcf;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E331606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 02:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E331606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvrHsKcf
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55eba406428so28880961cf.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 18:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797648338; x=1798253138; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NK9Edqz2Bvn6ZVHq+AYLwmVbkctwbTEByFrALiJOZZU=;
        b=TvrHsKcfXBiE/gZcJHlqkMkH2pOa8ftrRGgX5h8XCgFXvpwewnfnVw+v2e/sK5gclf
         4XQ8F0r/rawQvjq9Do6b993YL1BYjvDyvXaMpo2tl0ysBFk1PGJV6zJOQVuwi6KKgNPn
         RKgLcJvx+BvxuoctzcScMvoHjJkVGGuerryNFF1Vmvm77G+Z5rg9gfaX0h0pVvmjq9Vl
         9TaFeYCznnRmK9PjWhHapQml96558X/dBZzoOIv4nqz8VXsQzSSZTqwrxKR95CCtxCCr
         O/PAI33FuV9oUOQOM4ls63d3BKnw67fjiV4a9yPFUoohThUS+K4i3IAdutGKfKBaNNpX
         VtlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797648338; x=1798253138;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NK9Edqz2Bvn6ZVHq+AYLwmVbkctwbTEByFrALiJOZZU=;
        b=mZFHaFG2YZpc7o/9R1mtPDeQlQkTM00MXukSEl015rBeMDQQWXNjpAm1fFhhpuY0SD
         VIDmgTRi/JOSz9iJUikn+YRjOE2Zy3wrAD4gLFb+uWGI6fZyMQa2VKxsReSMDDWrmeTM
         zAxNXI31zHWxmde5waMf6GeHu2PQh5V7Rucvh+XCisu3A3j/LKq4ZFt9YG5cw+8s6/C/
         ZdCwXHBfnXdiCt3rPuEJdWNgj9Bltji0z6SVLL4jnOBMHIZZOWoI8KxpLLT2o8VkLROQ
         fhQ8SUoy45tsOGsrxYOVYDr1ndo7VxtYsurmdnDQsMlCBEiCr2eXsCNUViwuuLXA7021
         F4HA==
X-Gm-Message-State: AB4q+uFZKHk/GJUnwswDjjpDLyWWRHpht40055nubZLH5lvjA64CU7ad
	0rVT1yf6P+iARBQ9SO9pz/SMS1zoe2FdhB9KgQKFg3L99DCHsfzKIOeocgXSGw==
X-Gm-Gg: AZFdTZe7E5LcOXDWAM1Ypf4wAi6nbprBNOyHOr3x3Y36jj3GaqvuAMSKpZo1bp6FqUd
	QKfWmQoWNMDRNPFCTSyYsijJFsJzZrf9dHOHkoswfUYBMl1A0ntcGHRhUJb9aauLADD8R7D/tNm
	kHhhOKc5LkxDz3+Sowwf2u3ZCMUPSLOX3F3uEkwDKIDADCcMpaxuxKb2EJ1kXiEGwcdUMTffnVA
	7uApRfSBo7VZ1OUrZb/4M5nobYwGBKDpKxw0oWMvh1H4pz3XYs1ATY+vcOLXad4x4qwk0PoVVAw
	hLFjNO30+yQNA3FMSoV6abhfeqXNVrFPN4Q62ODD6BtkGOMqfoIbNUMGKi4lkYzj8wF4wCryEa4
	bhqJh3+hL5Aom73LsrDdpQqnOyxMm906yCq+oByCGcerhRJFiaH03KGyLv1Wvw2DGKWJ1GMGLXL
	ORTq/X5cMov1QXMe8S5azUOS0EY3u3oNpYt70sPiwTjkPvsJS18R+UnhicyRoXsVXlR5wKbuKDu
	vriFtnBPm676+U2h3WkX5arOxRzfU20QOh7Gixp9nLYuymVh+wTfe6cy7UEmMEF1VQBzXpjRwSI
	UBSix0rXmUshkUwbVktl+pj7/cd8yQ==
X-Received: by 2002:ac8:5f52:0:b0:560:1f79:fcaf with SMTP id d75a77b69052e-5606c456909mr3087811cf.20.1797648337639;
        Fri, 18 Dec 2026 18:45:37 -0800 (PST)
Received: from [172.17.0.2] ([40.80.244.180])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4d024dsm4531371cf.1.2026.12.18.18.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:45:37 -0800 (PST)
Message-ID: <6b25efd1.45f085ae.85651.38b0@mx.google.com>
Date: Fri, 18 Dec 2026 18:45:37 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4663067337269967838=="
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
To: linux-bluetooth@vger.kernel.org, chris.lu@mediatek.com
Subject: RE: Bluetooth: btmtk: Faster firmware download over USB bulk
In-Reply-To: <20261219021239.2253-2-chris.lu@mediatek.com>
References: <20261219021239.2253-2-chris.lu@mediatek.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4663067337269967838==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1248599/

---Test result---

Test Summary:
CheckPatch                    PASS      2.33 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.14 seconds
GitLint                       PASS      0.70 seconds
SubjectPrefix                 PASS      0.26 seconds
BuildKernel                   PASS      27.62 seconds
CheckAllWarning               PASS      31.20 seconds
CheckSparse                   PASS      33.15 seconds
BuildKernel32                 PASS      27.16 seconds
CheckKernelLLVM               PASS      29.09 seconds
TestRunnerSetup               PASS      642.00 seconds
IncrementalBuild              PASS      27.92 seconds



https://github.com/bluez/bluetooth-next/pull/1416

---
Regards,
Linux Bluetooth


--===============4663067337269967838==--
