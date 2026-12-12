Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049177;
	b=MqTvJoq2szZI97t6lJsTMR984DzsUkoZ89u0yT+JNbIOq95aC1irTOCXsNcm9DNXjiWC
	 XVAkL6HldF4BlTjFEz/Lop+9jzJ/QjryMLs4JCtaHF2Qo0vZB0p7/14AnZsjnNBGE+FEl
	 dDg8bDQoWf38hUCDCzfwDR8tIbCqF9ymuNpYiSPgrBlPPr1NdQiv6Gbn9mf98mhE/HfTC
	 MRSItNskkEgGv8PAokjNxna0k0XVehujoIsZJ7P4gk7aeAGOMbjVJ9BEGemEObUdf4O9Z
	 fQt3YSXHY0MpcE/WtBz25+6TxyV8OeMo69R0mpgMynV93vwBYXjtNs/YlvJ+JiATP2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=J0ub3UuiXnJYfyA4QvcQ+deFsU+T2tC/2VGIdqoIn14=;
	b=2sB+6h7niuxm2hlAPB6C7KVIv7aaLrueixMoE0TFiOaebcMVInye5lkgmsSH5DRKbiF9
	 PABu7L6Coj8LQLT2VHnhY2JhHhfk8u3o0Z4cFWXwa5vteTq+Z8UHJBM7x2qzzrhbE0hN0
	 jxMuBymb6jDINiZQcJ+9XS6rCfY/ol2RGBNG+JhSFaqs/xfSc9fsrPx8d4YkaZY9jDF4Y
	 WqZ1BWEV5mpD0dB6RH2vzEz4P/W4xck3Yhes8LTylxSTeJkH8j9gzHgLosv79Ggw8ovUK
	 QWhA83+YvqPfSRjIIz2ckdZYhY+USYp+Ty6bFfzV+hJ8snvAf6f6V8sOktnaXncL5xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsGHs3Sd;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D0C606A331
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 04:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67D0C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsGHs3Sd
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55e717f7c9fso14954521cf.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 20:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797049175; x=1797653975; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J0ub3UuiXnJYfyA4QvcQ+deFsU+T2tC/2VGIdqoIn14=;
        b=fsGHs3SdbS39ZyZF84E6I91D0QEIFxhwHtw53nqFlU/OpARyiGiFx2QjlYVbhQil5f
         ekYMgb2eJFAmtLtPHsnNhlnGpzrKPClHb0+ib4M7IQCkoqpN08itm8DvD32dvvDQb6fQ
         MCdIaG3BxNDGwzAEGzPX44cPoTtu3b1vqn8R42WRDtWVnBHg0PjDdlNMMSXvVRc+Cpg9
         VlHxmb3Gfto7ogRmCOaswM3D2B05TyySr4nKfmYUVL0nDj5b2jDv7NXX+oATUhUwdK6/
         o373SBPA+TUPdq8kvQqwbSb+4IpIi71gvTIcVnawq30JmiHvfepFqdyKeq9ayqEA8QPZ
         eBKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049175; x=1797653975;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J0ub3UuiXnJYfyA4QvcQ+deFsU+T2tC/2VGIdqoIn14=;
        b=w9G5Bs7NKC7m5niaBEbu57L8hXjBRqrX0F17xhv4YfRE05pJnTZbi/27XuUE6k+4KL
         IT/PaWWDZbMsTKisPcEaJWScwtyHCT+5ac1+Npol1AjEGLsbIPAWSFD9ZwteBExAUnk6
         nDpplxB1REWM9Da9G8FYjaOABrKcrQ5aE99X7GkFd9ESMa3W7OodfcC0nGwsYvH3IpaB
         TEFKwl/1RaVryOlC4PGNUKu3WVo/VFSaGN0YQdY5zFdTexmmDG+z9ZF/oCgIBQ7xSaDv
         iSRRGa2zAl77SmQ2WwriioQv/aEG/Br3mfVie08khrencSjrmGt6/WbSi+K3F7ydJkY9
         Obgw==
X-Gm-Message-State: APuU4Z+2/A1Gp1d7gvjLY9bIvbmf9hX5Qu3jtsOO/EBhLe/oOCbTMW6m
	jYGYI0/F8LAqhVXdLSDrR9Aptex28jVczZV+JvNdw+YwxmgZtw9fFJgVv9UOrkbt
X-Gm-Gg: AZFdTZfhZbznPKdXvbP+y9p6IavoGWjggdFE9LGT1kWz5JY1runmK96D2e0xnvZSqP8
	IpimGjjcYLRYt6UIHPF0AbIG56JqTRLANdhrDKvOy4jXLu0zMM8hDJqh0e4/mO4FB9PzvZqNLQh
	/jOIE0MkJAUqsSFwGjVZ0cSdX2koUAPNxrVWBt3ylomwwIMFMawudT1KJnUZ19CEjf5V0YCOywj
	Rp78/XmeJGoYR45Yt9H7vCqwngwUZy94l4XdOfuyerZrTivK+OtSe+nj51uEs4qNkvxTENYz8ax
	nw6vp6EVRM7zoXd9O3gAFRWbFuKRWqs4Ncx4BO8dayOEY1c7NL39D6PU2VOuD16PGHvuaFs3SYR
	jM6jQUCQpS7cSxKZVN+/q3G45fAbNbzAQ+LSW6YKM3qmJ3UAigHb+zpCxLV6MMbAoMis7eUsKd9
	UDLjsuBa9gLJ2+Au66ONIFTGeKYn4pOmiasi/D1dc2+je+wW1iHD//9FQNwCp/pivorzX8dtdKB
	IOIY8RhcoKaOUbECgJ5COcDK3VVFCvBNcOdUZ++uiLC6byPiAxbYNV44XFzmmqu
X-Received: by 2002:a05:622a:1a85:b0:55d:330f:e2d6 with SMTP id d75a77b69052e-55e991c10d2mr77133291cf.26.1797049175429;
        Fri, 11 Dec 2026 20:19:35 -0800 (PST)
Received: from [172.17.0.2] ([20.163.192.211])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a774ec7sm30438091cf.16.2026.12.11.20.19.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:19:35 -0800 (PST)
Message-ID: <6b1ccb57.9296976d.12bcf.bbe9@mx.google.com>
Date: Fri, 11 Dec 2026 20:19:35 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2651055548823606697=="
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
To: linux-bluetooth@vger.kernel.org, yuanfuxie@stu.pku.edu.cn
Subject: RE: Bluetooth: hci_aml: initialize aml_dev_data earlier in probe
In-Reply-To: <20261211152056.1711456-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211152056.1711456-1-yuanfuxie@stu.pku.edu.cn>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2651055548823606697==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240102/

---Test result---

Test Summary:
CheckPatch                    PASS      0.75 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.34 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      31.75 seconds
CheckAllWarning               PASS      35.86 seconds
CheckSparse                   PASS      37.77 seconds
BuildKernel32                 PASS      30.81 seconds
CheckKernelLLVM               PASS      34.02 seconds
TestRunnerSetup               PASS      749.87 seconds
IncrementalBuild              PASS      29.16 seconds



https://github.com/bluez/bluetooth-next/pull/1349

---
Regards,
Linux Bluetooth


--===============2651055548823606697==--
