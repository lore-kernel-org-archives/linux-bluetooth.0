Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685736;
	b=Bh5GiiiNn+O3Y0Znc7Y5TW2QO0c+BU1bB7YDwrtH7GJ8QplVQHZLZWe4H3QsBpyP4S5r
	 cF+hyk/v2cv7mRV5FGqgowMzTnJjztGNrxkj5HK4RAaao96lDMoKcNXkWqlS2VUK7QeY7
	 zvReNjeg2bRgMWWsNCGTAc91Izg69gLiAZ9OHAsH4ny09v5JqInNIwFJgkBMaF0uWwMgV
	 sTPdDqE7+w5Nwp/uwf/IkDwbyZsOpICsfRBDrzlzt9Ujcp8KUrVV+VaWiJ4ZESj8Zx3iU
	 ibELhZl/dMhHYEz4PEVOXfENcq0ExHP0qStnF4C77d4+SMNoqi2fkmn1Auiamy1zK+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=CleBF9BTqkMmGq057OmNmqWyVI9/0pmrjpAPT5/OR7g=;
	b=BryyDvMm8K+3XtlnL7afltLOOAk9hvr+39n/hGkHNj4HsQ1h3p+cyuUh5JW4oDYOxZzr
	 DkScABrI/7JWI46CX+s6CBsnsBMkNl6yg+4PAjbhncqVtG7IlNJ5qZ8cP0woHEeZOw7gU
	 l6g04CwDAoqi1mpmbBLq/END8bVXTqa2rNaMTQJjgAIgfDgEXFn1XrH/g3uWeM9lvB2Mq
	 8dGI2jXaCcroE+9whcPBV9wDGkPB6Ny0Iz5wige8QHyWTsjEEOaiVM+NIrSs5xGeDlKsW
	 fm4f7XSnNo0UWGV8lpE3YdnuyWtYwJEoU3tFb00UgwogL4n//VUv37Tg8vB+5k+FH2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFd1d2QB;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F03B606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 23:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F03B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFd1d2QB
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-920fed989b2so42017026d6.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 15:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685735; x=1797290535; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CleBF9BTqkMmGq057OmNmqWyVI9/0pmrjpAPT5/OR7g=;
        b=dFd1d2QBzJLgby192Wi4FkBnEzlFLtZx6V8FC+yB9EjcLWmZwjMhYzWF5TpvPEUTDx
         hjgutFweLvAZYTTap7sZUK26PMv2MYnVHfhWcewK0nZduUiFPK3cfw4Wg3LB1UZyc4Qn
         1BkN5tfqpvS6IKToaJ7aSQ3+FWZymUVZZ9zwYbugEmxcsQkkd24RV7v1y+otqRF3R1G7
         jKhv1h3L08OAl8wNsffdpeFz7MgKu1Ii5xL/FNGmANM0UBf1xU+l/mSHiEACy6EMv3PI
         +dsMyW5FJ+KSkTJm9AFm2TOxixwQctOIz3kk0VoIj3SazJ99nKzVxXmwmuTAYRj5zXvR
         Z0aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685735; x=1797290535;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CleBF9BTqkMmGq057OmNmqWyVI9/0pmrjpAPT5/OR7g=;
        b=d+xbuyqxYZOUdI925AhRx7vt/1UM5tSdLIKYCNL9lYiQEl/jg9XZQZZkQ8+jd8R2Ok
         1sxrNIEslpyuZ/Km75/nvqECAG5Jtu0I4xboIuDUyJX4uJNrSvjAV8O3gzJa99R9RcA0
         Zok1zJBHGDu8PwonfIlPM9qdibUm3lSnx8wdOHX3jw0Uel+riFR8pbeThVhlGD7Qnilt
         VeqE98JB0OEu240HCd8lErDlll/UjwqHosxYuvpc3pdpk1TFQWKe8FgnR8+CHvX4z7/O
         UQ/CpDXeL3o+I1ZSIl0W/AqxG+NOyhTf2uzIamKOIwX09oSxdUWYMdWnrywE6xfpCe9q
         vF7Q==
X-Gm-Message-State: AB4q+uEcmJeEToSNCPUBlY1jRaRsCJ+3COJdS5sP42l58y76wjCftqZ+
	twSqZMskuPE3WWCuaX0gHZipyCpngEJiGP6yUZAbAUFBfmcOz969AbiR4mJ2XQ==
X-Gm-Gg: AZFdTZcj9Y9MgeyuKDuqvHwaECk2QRC4avBQF0+vNP4w3yX1poSnypkNbPcCcGWQz6V
	mZvRcTSCRsQEuM5JAy7z6l+WE67gsoSSPMPGW27+QIMvcHQjNctnse4TyG+HaSt0DlxpQ//n0F9
	ynbBEGUtb52JkU63Jql0ut12h2wkK6NgY6OVViA3Murz5bMmj4ZSTTL6KfHO7+ms660iDpfv3gO
	QDtm0n2BToIt/0fui+yxoKKE/w5WXua+FrrbvAGPXToVE6tVBR2o9YkuHN+bOjfveRqqrme2Tqf
	rAUlfbTbgD2ermV4UlZ+isjVr7Okd7RlBPu6hqi8x2FO+mT9Kn2VR2U/UPsCzOWDk4zywAmtYUa
	DvBg73aA2lOGrPPi0BGWZvzm33CaHViK5XvQzONy5s5iIgecnya27VqCmUjX/EhgCWUDY3n51WF
	oX6mZNzt1YAXJgjDFXCHNvMRqZqSvFYSejwstHKV9nYzkR/ppWWIX9AAM/OAnHfWx9IYCcCkTmB
	Glp86sPzhpIaAwZRD9GT1jKAKJP6zNDe2x+0En0GwjzxmWCHds7fKsNO/BLfaSfoWhQeHzUu9zf
	b8ksmw==
X-Received: by 2002:ad4:5de4:0:b0:91c:7f1f:2c9e with SMTP id 6a1803df08f44-921e268a0a2mr185580706d6.55.1796685735591;
        Mon, 07 Dec 2026 15:22:15 -0800 (PST)
Received: from [172.17.0.2] ([20.96.175.0])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b3d22sm99722086d6.40.2026.12.07.15.22.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:22:14 -0800 (PST)
Message-ID: <6b173fa6.8d4db4dd.2b279.ee29@mx.google.com>
Date: Mon, 07 Dec 2026 15:22:14 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8917541068005588464=="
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
To: linux-bluetooth@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: RE: [bluez] tools/test-runner: Add /usr/bin paths for btmon and btvirt
In-Reply-To: <20261122-tr_paths-v1-1-044cfb9521ac@oss.qualcomm.com>
References: <20261122-tr_paths-v1-1-044cfb9521ac@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8917541068005588464==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [bluez] tools/test-runner: Add /usr/bin paths for btmon and btvirt
   Pull Request: https://github.com/bluez/bluez/pull/2872
   Created:      2026-11-22 17:49:00+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============8917541068005588464==--
