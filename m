Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871049;
	b=QncJb0IAgQqWTL+mDTfHna/o5lweeJL4DE24sq7+clpauuxrAca1/uh7ymkWLV31a1DM
	 ZxgNdeW5uVq9vqwg2g0DRTRww6vKqdrme57bUoXUPNvWbyIDsDijbJS0hGDJr2Is0kGN7
	 L4vDYdz2bV5etBXWLRTES7PMHhkvHxT7f2mmlYCW9GqXJkq7TaSr6zzrypJVR3wLigwPo
	 YMXQZJW3Y1BBnZR7A6CQ2S/rVSnY8IuH53T/Y6eac2vjvN1FYtDJ5CXY5UkdisfvAM0Cp
	 mn+qzEGnQlagVi/cXTUmgxyTGwVgfY+jkH2PWpHBBuW0sEV7tq2apr2krr3GUqZHxOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=JjGjkFc1OEtl/jc+ZxrhXYllFqoDf3tu8cmuW4Vb4lw=;
	b=FZtqiRz7wHZ/O5MXZun0Stk0L7IOHdLHYGgv5VgYzyoLwO37OC9bm2LNE/zsxuPUEATQ
	 rMNvP4rJj6H5ZNydsAImtYELBEXjs0/sCXQwj35cn7oKHM34R60gwz4h/VU8Icjbojfbt
	 aIZcq6ZDQpPot3XWYOBUim+W1YAtKPWRF1MIvNkD4y1Cm4FuBZT85F9k91H/iFyNIRA+B
	 uKGPlvsy34a6UyiFWROTjLwxBEKSbZve+Qvebk0Dqz3eSN5J3ChhMGx2H5IuAy/QRaTyC
	 KmPWFp/fwPPu3J5dml8c74E6NgOG8je4MtC7M5po7ueK0ALbzRWjvlPmZabhzkJUe/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcoB1HK8;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB435606A333
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 16:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB435606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcoB1HK8
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b0361b7cfso432382385a.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 08:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871048; x=1798475848; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JjGjkFc1OEtl/jc+ZxrhXYllFqoDf3tu8cmuW4Vb4lw=;
        b=jcoB1HK8neuKYvDpxSvOv7+CT3TQ2ezXHPyYyPISnuCwrwnt9KtOje5TOhp/1ObDkE
         UaoiRTnn17lCq/pqWEKMdSz1y73gD3CwKSL4nE+BbwEnPYZ/hqXkYRxyVy9y6OCFwY1Z
         nrnxbVAzX4bU7u7VKmgk0bmLCn2YykYCJm9+U+dnIPBDAHCRgjJRHs68dtsKasTY2BQW
         /lYHMiJ2shsGzGgRnfGl0IvgguXYsxDd1Hah8on9ct3VMyb63scK3BI1B7cZFMfqRBgc
         DCImz1oJAdkTPlIvPyW7sRkqzcq9g03NRSc+kVJAgVIIym+6UxBCuQX7iv3eQngiaPwn
         15NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871048; x=1798475848;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JjGjkFc1OEtl/jc+ZxrhXYllFqoDf3tu8cmuW4Vb4lw=;
        b=aBHbUbgz6JAIns5zqifAs1+BoW/EcfWQmaDvWEu676ptVD4YnBkxz73nE28ZNicbqO
         LHdVNS+VestDXp7xU6SEfEnGKGjsTF4aiFWAv25k0JS7cXNo3oRa+avwNo4nd9d1zJuE
         8jJpuszT+t7nviImCMdpMudLDVjVp6PeGtEqeGCVUnXmCzQ0DedxpE+jAxa5luvc42ru
         V2FIkUMCi5QqQ+VliDrzJRbprw9zQqRTn3oLMC2rfaP5Ne8GOZPHSMWYphO0BZb7qvOC
         u82IQqFpWhqNOkFiMbCHTRzHKM0zu+Xf/Isv2Ajuwv1mHJ2C0pFTaJbmvx9NCtQyUEEc
         WuCw==
X-Gm-Message-State: AB4q+uGfjnlcxILNPcEcXZ1V2humF/mfeD9ttdjNqYVy5QEFRcQTgeeI
	aIsjzAPstuiXav3AW6UeRSEPTpwg3YCjysZzKN+iZ1vplhXdYlgpBo4f1ZPyIg==
X-Gm-Gg: AZFdTZdHSM+LS80vS8iuuE6VJy5tUC4A1ob2r5FkTB6iAGcD74TdocgTqb9Zo+k9qn8
	h9o+x5vyg0IFB7AyDI2Jfr6JZVTJYA2y9EkDCynF3GZHg3heKzy8ENSqLu5zqBLMCA0r/P8gIQW
	/QBjrDcUfML1VTTlMn66ibqDBya/zZi2w9eFPLZQ0sjvV5QXdQ3/V/ZUVyrWhhPN8sNBkjLLa76
	UgR9M36C3wtl+KHCliUI2fDJtM5YuWmQ9q1f/x7LB3UrH7f7FkGpAjC0dr6p8Bi7a9G6ycRS4yV
	0YBVYdr1TWv1/tubfzTifGuPl759OktU3LHNe2D7eSEjhC7AeW0vSpGubT8fmLrNKGbqKntSqvK
	5Rn5s79w0d2tNJbM/W6EY939CxpubCPw6AmF1hJRc6lFN1ACRCLvfSzw0Hya0zmHQr/LceeN6ZW
	ArlwyO6ir7qauOMw5VewLKp2yq05oty03QNfZaqhTjNNMr+n+bN822SIflBXJfRi3+xx7F9hQyD
	mMafMeeDJdiWOh9TscAq/dS76Nd31PaU8vt87mS8NIzR5hN2H5tav478PbNpifrdR6Ka6j0qC4j
	L+sRieVYhA==
X-Received: by 2002:a05:620a:c44:b0:93f:5ac:14a0 with SMTP id af79cd13be357-951de86cb32mr1401612685a.67.1797871047771;
        Mon, 21 Dec 2026 08:37:27 -0800 (PST)
Received: from [172.17.0.2] ([48.216.234.239])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95316516c2dsm413258585a.10.2026.12.21.08.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:37:27 -0800 (PST)
Message-ID: <6b2955c7.126b5116.121fdc.29da@mx.google.com>
Date: Mon, 21 Dec 2026 08:37:27 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3999348540883628284=="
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
To: linux-bluetooth@vger.kernel.org, jgallegohijo@gmail.com
Subject: RE: [BlueZ,1/2] shared/hog: Use Write Long for long Report values
In-Reply-To: <20261221120338.89899-1-jgallegohijo@gmail.com>
References: <20261221120338.89899-1-jgallegohijo@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3999348540883628284==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1250246/

---Test result---

Test Summary:
CheckPatch                    PASS      1.00 seconds
GitLint                       PASS      0.65 seconds
BuildEll                      PASS      16.77 seconds
BluezMake                     PASS      239.57 seconds
MakeCheck                     PASS      14.06 seconds
MakeDistcheck                 PASS      121.21 seconds
CheckValgrind                 PASS      300.78 seconds
CheckSmatch                   PASS      267.94 seconds
bluezmakeextell               PASS      86.24 seconds
TestFunctional                PASS      1657.97 seconds
IncrementalBuild              PASS      268.42 seconds
ScanBuild                     PASS      988.46 seconds



https://github.com/bluez/bluez/pull/3084

---
Regards,
Linux Bluetooth


--===============3999348540883628284==--
