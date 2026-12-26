Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304778;
	b=MNS2jUnAd6gZZS6H/BoGMjb5b+3lQ1RkHiGwkbQwH7k4dBYLp5/wwmWLNjG5pT1vq+vi
	 4FFHYQ+LabgFk9uhcmU7G4o54LLrytS8ExqRudOXe/PDIjcAto4FgZDoseHR/ecIooCKT
	 cb28skbuFAS/YF+OIzbPQW7cXfcs3oNE8BuUzIhZzZVXgXmAQqOnKCh3zOCql+E7/QAVW
	 b50u1BHWZli0KYRDYpZIZh87HZ7107d9Vtb7SaHynXPko8cRk8xUf9Oz51FWA/Ux14rGi
	 hl6XU/ZwMXrt3r1DkmFx0YSW0B8DZdM7vqtM4j56CV0sexbnfSa3baWij//pEd7ewcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=Cq89MlN+M8t/5QfCFM1wgVjyX7JVupDZu6sTNPt0DVQ=;
	b=UH2s/klPiQpa6pOjWYL/MdXSvJunz1nmp2j6r6kUAtGnp4hhQVCV1j9W+8N6/4Ohd+w7
	 5/SkG+vQDTQtV3WeHVbi9o7PKe4wunhLndEgwDm7x0TlwVSa99U2Ol7aXThluZ7abJGSt
	 4TSkiUJFf8KAFs48938Eev3aggKSFychSZ5n22trz4UQUavYjdH2WnA+QmbIxNQ8/Br2f
	 OUs02q9To5eMhNjBG4r+GPtpeg1919AdoWQ034BpHo5pescvw6rEnnwg6VpIrD0Uicd6h
	 BalJg+UiWGXEWSnwMMqltFEqVzBnplZcwDO44EEI8tCUymXie6FunMN+f1W+r425Ahw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IBnUdEe4;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D632606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 17:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D632606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IBnUdEe4
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so6063995eec.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 09:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304777; x=1798909577; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Cq89MlN+M8t/5QfCFM1wgVjyX7JVupDZu6sTNPt0DVQ=;
        b=IBnUdEe4i9SoKakuCZQBUHXA0EEMl/QoCW5yarmBbJyZe9zC/ZxVH8XJwaq1OZ34jQ
         UpfE3CKKrliZ4d72etX1BxZTmqzgtzLk/ls8FLsPtM4NrGhsx+3tK5h71QaT1CkMEGhu
         F059TzAunnp1rY8TKM7soXiXF1vABuuX+G1cWzDZ79C/bQjpkkSHK7mZCsZ2dDfCJ6n/
         udSct4Lo4QqnICz/fEZwIr+xjVf0Y4U0vH4fgvlVkV4iZdVEzXpRZnIfHy1hq5GxY7Wl
         A3ClYya6Lx/MK69uZBKiiZqOU9mLcES4BqXumUuOTDFiPL9sRQ/B1BTnXivFyDWgP6Wo
         ES1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304777; x=1798909577;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cq89MlN+M8t/5QfCFM1wgVjyX7JVupDZu6sTNPt0DVQ=;
        b=erjDXe/X/6fgGV0Roo65JZ0q0ZESe0gwLFcAK4tEbNRnIc1MxL2SxxpOHYvbzOEYwV
         zDCu9MkO0BASEs7J0O9wIyrg5TVzllSReeKkoTdAKhJW2/pT4Yn7M3e1KrRCMlluIRrg
         jR0/JPj21nKFfPqBltM8kAE5VH41R14SUsK40PBUVxGhWvd2Tjhz10/x5HV0VGexju3a
         2NRqylB9XkiUDrSC1sedtnvUu6rTBhq/vXU570U7KjDXt+CMcfkYyK5x81Ci49A//Z7p
         T0QfIBllIysRdH3RkISJLTjXW4eDR+cBiKoOLvqWCg7cqIy6TN8DQYiTLBHkg06yU/vB
         LGwg==
X-Gm-Message-State: AB4q+uHPpv0enMepq00xT5KIQ2kSLuewYpu2XTsGKfgNP1delWvCGj89
	Egc04zMEdDAGLR+Bmuxr50ykgAppltUPCWYu9I1FRvh0ZI6lRbjx00v9Qt3htg==
X-Gm-Gg: AZFdTZdBKGFa0gmVuzj87f8r0A0hp5/BcBxnHOi2aAxULvgF+uItNmj/8C21aN9YTFW
	vfBF5GdwDe1pAzHTjR2GIkp5E/U3QgCFRIt9A1W1xUbP911OObQ76VVn+tqUYITuAoed3+u0Vd9
	E/xMB5jpk++0WcIwb34x1AoySVewzX8K3AVqhMlVi78oyjt4Oe1Tja4h3H3deqH7M15c8NqFtAz
	Ev3Vn75OxVzLnME8BfYqTllib9H7iWDky/L6pZxGh2nGSCja5fuYu8BeiDzjLmVbNZOR/vHrtL3
	iIKuufyVz8XIm9ZiWV/E2+U4HPieG8kGHT8z7KwYCpLYovwq9P0GFm/FB+h1KL2d6iMW68xejE6
	t2JWi7s01hB7tBV9fNuX7fqn6D4PLlM20qO8D21z7XtOkbx2tXCDwsvRhXk3dU9ow7xwdWK6USn
	T6IbD1ILQ+2qaJ7Bj9a3ESf68PKPR0hTUMkfnqkBPlY6EphTZLqX/wooBpDh5GVMxDCljRsrQYq
	digG1e5FrvBv4bPQKHPCxnBtuD2jhtHi0lhbc6Uxr+Ub0QrstxDUzmo8Xmd+TNm8UEJ8uGAWkwb
	sdDCMCw=
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr22429962eec.7.1798304776924;
        Sat, 26 Dec 2026 09:06:16 -0800 (PST)
Received: from [172.17.0.2] ([20.25.153.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm8318083eec.19.2026.12.26.09.06.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:06:16 -0800 (PST)
Message-ID: <6b2ff408.bc94a33c.65362.61ad@mx.google.com>
Date: Sat, 26 Dec 2026 09:06:16 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4225357827736992889=="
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
To: linux-bluetooth@vger.kernel.org, arsenova@a7snv.com
Subject: RE: Bluetooth: hci_serdev: fix hang when unbinding during setup
In-Reply-To: <20261226113021.1323598-2-arsenova@a7snv.com>
References: <20261226113021.1323598-2-arsenova@a7snv.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4225357827736992889==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: drivers/bluetooth/hci_qca.c:2123
error: drivers/bluetooth/hci_qca.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============4225357827736992889==--
