Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767814;
	b=jlnqNinh7Wy2PNIbkU6H06mJWNhy3bt1wlyT00waVV0B7YB9PiyQavMPYyI+x+p3WoFl
	 ccuVzNNLjAL7lV6nz2XdXBaYqQ3RPu+n4B1UDYyY/TArggBPkkPWSgSFmgzjSM/J1rs/+
	 bO2d7aED5JfRP6FeLogYmzIz6M8k72yqAchQu+d76jMcpg5v15gZD7dSS2eTGkUaChsRm
	 bMGAwgZjUAdn3SUdrYV0WgUQeebPn4cBWFP2ppAgZEKEcXkDfxKr/H2rX0jhCHuAXJQxj
	 oinc7Pm/zg9b3sc8jETqBosWrI+UI4bwc2sFZ34+671rwgUD4tn0pVQ5mQZADYKnyyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=S4z5SDxuSKzaoAyps67VK0L4kg4OmHh29ktgg0SJSN0=;
	b=yCZ7sLkVHOUctsBm42uIuN1ffWJB9S2eaJkvfRHXWJkRBUin+XfS5+KrrDES45KxMzRi
	 AMmFr8lJrDrYFilVkz6F/e8MjuPLsgT/9+20AeSAmcfFcmhKREW/bT3ZQmg2eg5hKensn
	 rkw0Oy0hbuZj1/vv6Ks+4suFl5xUD+oQa43fNacK0pPGF0ejDyoXw/8v9UzkHNWUDVRD1
	 sHFKUdHCY/rNEiu0AWG2cL8mQeqwTS/BW6lBC9wBxmdObzLti5xIxxouWMtmFg2aVFlqB
	 FIyd7cRz1nc9fyT1W/WnwRH9IBAJFRXhisjpfsTiMWbjYWT07jUKGk3s5ZCtIbg/5Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5ECLPhE;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E6A606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 22:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5ECLPhE
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94ac21de8efso36570785a.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 14:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796767812; x=1797372612; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S4z5SDxuSKzaoAyps67VK0L4kg4OmHh29ktgg0SJSN0=;
        b=E5ECLPhEZLOFTPK/tTNHQVyY1DfuQANQ3yxv0oGiJ+W4TILjOxO0zYpw9IQ1i9sNT1
         DU/Tlsgn7U8mUxPiOKZg0d8HO1gtM9C4AFVvNTvA7AOcVSYs0GXcqYa6D7+AEpHZINqT
         XUb1agijmCYLb6vKWyhCEk1NLTCXTQ49u+piW3fz95U6o75DRI6zzwbAZHjiBUXwrqzF
         XrCoVhdeKdOynVHbr78ot4mpsYX6pKcSzrMhEOMAXSspmoMbxmM6usAzlVGYb8zFSbs7
         ciNkyzN8/H9gJXQsAdzNXOVdlXm5ylbUzehutHE93OnV9+23rgTlrzhPgTrFeG3/0Fbz
         yrzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796767812; x=1797372612;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S4z5SDxuSKzaoAyps67VK0L4kg4OmHh29ktgg0SJSN0=;
        b=uFkOGgM21iC3W2PNSlcc8SUh+MUPHOPyKyc9f1VCXBLSvSW0mlcXlnK9FxShVuQ91G
         p+sDrl/Agh4jcKer9+KbQyErjbFxGW5DaYKBg9ja/DoL9AimKRSLuN/LHXJZ+eMWIKOL
         duYVu5ZKOWsDrxvyU53o6p30NcY6YA3aUEVWgROS82UroPKmMnDnToDjWkaQP2apLiBB
         DqnyJw0B2Jg7jKT3dn5JO8BeaQ9mvOYeqVKhAbyISdgQkWI3nQrJeeqe/Mq6HGbvWsNx
         Df0ychyZE3XlBc/RJ38G3pvZuDjBMYsYD4HZGOidC9GnHyOy8RPbr/laoEHwVX4MJZEL
         QAtA==
X-Gm-Message-State: APuU4Z9PKRtAsKiILdpPu8dmut0xv6dNd1lSQgFCaVBnUjXRTO0srHM/
	jyN4ji9ZuoktwNFZGVLo/a5uV1j/LHbsQgBt3TZFWulH3uMBx6B+94t07FxLHg==
X-Gm-Gg: AZFdTZd/+DKBkYR3ol0iF/+brlAPWoTmt2mEM++9Os64qJ9QcWu9Z5iS+FJYdBSAEWf
	MteQdcB3Ccm/iq9Veuy3bO8L2NzXBF35TPx9+w7H1IKWRj+PqIFDn8rPdyqBJJIwslyIoJx4rex
	oVkxJMfVwxTkXd+o2YgOeC4pmw/x4qtD5DAjF3JUCdp1/VqDqi6ED5kbM5O4mlTbr30Tt2AUPH9
	RwrFMtWPwyZ/kLFCwc+x4ecnEJva/SYFw/399Fu4+8eX4rLMLFOGFPgMQeAqvVn9sEeLLxjqWLi
	cLCqnnJpIHB4J7892Oj4JrvYEB+VHr/7Fk3fYHBxVWcBNLfzHLp6JtwX1B7Vj/C5hzDdvHm52sb
	7Z5EJ6Z6HL2G5gK/KkcmBJYItPFsqX4XKGu7l1JAe8cIy4kDBfC8D5cMnmv6TgGweAdzG/Ktvlb
	NZvDvJymP0bweF2isqb5DgCiG2xmjLIJvAshFBWRTJMtouqH96m1sC0eSJ3wArpy7s8lRtODAxH
	fpWEQGinDc8e9ud2kT66QDEQ8mOCQn7ljv3mdkmYPrKwu5HjnMfP+GR3CxU0BZF
X-Received: by 2002:a05:620a:199a:b0:949:7da0:af86 with SMTP id af79cd13be357-94ab45c36d4mr641863985a.10.1796767812447;
        Tue, 08 Dec 2026 14:10:12 -0800 (PST)
Received: from [172.17.0.2] ([57.154.218.171])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4486282sm26782285a.43.2026.12.08.14.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:10:11 -0800 (PST)
Message-ID: <6b188043.18a6c529.1582a.6d6e@mx.google.com>
Date: Tue, 08 Dec 2026 14:10:11 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0879996540635883346=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: Fix CIS handling when disabling a shared CIS
In-Reply-To: <20261208160240.2562975-2-luiz.dentz@gmail.com>
References: <20261208160240.2562975-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0879996540635883346==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1236000/

---Test result---

Test Summary:
CheckPatch                    PASS      2.31 seconds
GitLint                       PASS      1.57 seconds
BuildEll                      PASS      24.93 seconds
BluezMake                     PASS      401.33 seconds
MakeCheck                     PASS      15.82 seconds
MakeDistcheck                 PASS      188.64 seconds
CheckValgrind                 PASS      487.82 seconds
CheckSmatch                   WARNING   418.02 seconds
bluezmakeextell               PASS      125.31 seconds
TestFunctional                PASS      1460.41 seconds
IncrementalBuild              PASS      517.50 seconds
ScanBuild                     PASS      1509.29 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
src/shared/bap.c:317:25: warning: array of flexible structuressrc/shared/bap.c: note: in included file:./src/shared/ascs.h:88:25: warning: array of flexible structuressrc/shared/bap.c:317:25: warning: array of flexible structuressrc/shared/bap.c: note: in included file:./src/shared/ascs.h:88:25: warning: array of flexible structuressrc/shared/bap.c:317:25: warning: array of flexible structuressrc/shared/bap.c: note: in included file:./src/shared/ascs.h:88:25: warning: array of flexible structuressrc/shared/bap.c:317:25: warning: array of flexible structuressrc/shared/bap.c: note: in included file:./src/shared/ascs.h:88:25: warning: array of flexible structuressrc/shared/bap.c:317:25: warning: array of flexible structuressrc/shared/bap.c: note: in included file:./src/shared/ascs.h:88:25: warning: array of flexible structuressrc/shared/bap.c:317:25: warning: array of flexible structuressrc/shared/bap.c: note: in included file:./src/shared/ascs.h:88:25: warning: array of flexible structures


https://github.com/bluez/bluez/pull/3002

---
Regards,
Linux Bluetooth


--===============0879996540635883346==--
