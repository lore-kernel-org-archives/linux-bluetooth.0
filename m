Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203227;
	b=XUMQ+Q7cvmzHEaaCsumO5razPTj8lVCbS+LVZIT/1jNaKIc29yzkTbU20s8Kqss67ahf
	 /MuB6LPhgHpNXZi861W6x3ikITrKZ20DK/0hh5B6Fhxg2pJzRnU8vXuIWjRwLro1gMQLX
	 0UDY+JBJLKfpzog9Qc9b+rqUDJ/GEP62OzGEGDbAtWtKbPw02zrKIZz9Lv+Hm8NoQd+w1
	 YSjVuEqOwOGY8iDv1x5p8R+obaef03UP+7H29r62u+knrUAKgOK/JohQTIO0jjcVkiNmv
	 bIMWRioNfeWlmacB6PFlhjX4GH5GVX5StK8v9mUa2+SBVOKXsHh7M+OVtbCKmhTtpMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=/qQPZM8J4au34cNF1jtgtLq8EQhmTk2skZ4GE64boXo=;
	b=e8L0He89N6fTDN6G4z2PmI+KpBj2K/MPdXU1Mhn2lQflRtl0/ZKb7hRF/tI3OsPeU4u2
	 aa2kZsCcsZrI/qt14/JThhlZE61cdc4nOouK2aDgKkYdCiHvbJLy7p4949xT1GRXSaEhM
	 8Ob1S3ifTfu65EAgGH14MpThYbCT6L/ECvh9lKooluAC/xeA95yuwGBy/4e+WZJlABiAI
	 cW6ySMCLS9xRyo1eTU7Dgx8y3SACiMFCPLNLQDs3aCX0hw0pmIKUL+J109YdzpSiPmGqV
	 s8etpo4lamysv/j6AqB2LjRKmn5nfjXzQpBQL+AG+S5ChZjX0iDBjVYFJHxS/Vnw9Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmthPaD5;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F84F606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 09:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F84F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmthPaD5
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94959217274so1275900285a.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 01:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203226; x=1796808026; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/qQPZM8J4au34cNF1jtgtLq8EQhmTk2skZ4GE64boXo=;
        b=FmthPaD5UlsPvtiIDMj9SRt4Pnpz7ekON99iJ3EU7/FvvcRqbNV/ccRTnrIxE5utw+
         gmZX2GAly8Ji0j+/sSmQueekMmyXA/J42AnrDwjFRzVmBuhbmcBREKy0j4KuuTKUpxDS
         8V0qHqaiXd0kZatVKbaiX+OElysNJYV/hERFFyzehhyrK8qlkFq53VymRSKxDGdPo9rv
         yn9aInV4sWeTVrMtoCmO5Y/04/yrjlDuoaqK21ZVI/rslVZFFcq4yHHxav/CHMz8tNhe
         9uPy8lx/w1JKre/eHFT6P9r+Pd/jEEEq1p+BxYOmmmeVA+CHkQ3zWviDOctDKo5G/7ct
         J2kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203226; x=1796808026;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/qQPZM8J4au34cNF1jtgtLq8EQhmTk2skZ4GE64boXo=;
        b=DkXR2OJG5Janpi9YfG0M5BsxTsp+BGP1H+b7g4koufU8iRTuCQ1coaM2k04YB/PAUA
         DoI9IRXUTr1hhGcSJimV+3xwJhvkj4sB9JVK7+EcsUy/ppH6U361N8yQd84ucKIRU1Jq
         y+qkNbYQtCIKdydnbplVNuTRAu10weSEhklZ1JGFyDpq7WxEEjsu6Z2XA6ub0GuPf4Gh
         iHIFRvjpABeQ2/Xnpbvg3Zby2IFdhWLVS/2szUXP3vDoP8PWl/RH1nTrWyu9gDB6E6us
         uGwzZn/Rt6Nv52XS4jfo9Oy5HTKx9TwTLMU6HB4/R6xyHOYbIEFIKa1Hbat0H08G7lCz
         QTnw==
X-Gm-Message-State: APuU4Z/K2X5KA64UnUwkFRRT6WG9GitDb9rRf/kb+pHLJMKD+eT+HcwS
	DaBMlVdO/GM82BJ/vLfBWIJ1hSFT8XupoKy9JLAxiRTC803UNiWVITEkKE3Waw==
X-Gm-Gg: AZFdTZcFptcEMgPyQBwle3JpvHXu4ZzgmtjyARRHJhPlF34dX8bjqb+WjAwRSVcar3u
	9j5vXK9dMMoUYEHTdD0VC5ZYhp7S68znSTjErHg6lCWdGcYKrLDA1OP46nrJtWFkEYchIlqxNSe
	pOwmZcP5qZJ/YJfH5GKUF44hDdS8T35VKfonpGLWj5jBjffofw+oDP/WfIr5AU/G3rBWb+MrtYc
	7hyV0JgiTaUzzh3KKQ8fhi0NuZ01Yqz8n/Hz9uP5jBkOvwNS9H/0J5+Uw2GbyW9blOxoRCuL+aq
	eT3hSjCb8hfsF797s7dGGtUTaOtk+oHvk8p1WM96t+h1VGl1QujMzQeRoS2OPRfvTeFnLOwT2qS
	xCcVzkVrZfxkXwZEOAulGI6a1l5jr8mnEWOFvaqMmWYLWfyota1OD6ez5ZJfxnEnL1EZDETL1X3
	2bUaNpvK/G283xNChUOAqpm8KJZ7weMtAUJvHWSpKf2KBTnu9Z1r+UGPAhdRNarLHebYB0BIojb
	kyXitS1/5LYgNFGEI9DEZe89nfAyNm6VhcvpnqkhEDSMcg4MgI93jjaMfs0AIJPqaDdOf+VqZIS
	2NR0wP6JBoOUImGSL9ktVEWb2qy4wSA=
X-Received: by 2002:a05:620a:6607:b0:93f:2ab9:7294 with SMTP id af79cd13be357-949ba99c4f3mr7144175085a.29.1796203226143;
        Wed, 02 Dec 2026 01:20:26 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-41-210-138.compute-1.amazonaws.com. [3.41.210.138])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3ba04bsm3079251185a.24.2026.12.02.01.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:20:25 -0800 (PST)
Message-ID: <6b0fe2d9.3da936b0.51f03.b12b@mx.google.com>
Date: Wed, 02 Dec 2026 01:20:25 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1172168913607419556=="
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
To: linux-bluetooth@vger.kernel.org, simon.mikuda@streamunlimited.com
Subject: RE: [BlueZ,v4,1/2] device: Run reverse service discovery on the bonded bearer
In-Reply-To: <20261201195330.3564672-1-simon.mikuda@streamunlimited.com>
References: <20261201195330.3564672-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1172168913607419556==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: src/device.c:158
error: src/device.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============1172168913607419556==--
