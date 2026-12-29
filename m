Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574746;
	b=ro9BpwripV0cg81UE/mcBREIv8lEERImCn8dszJ4bF5OoLCRm7HfTreRRiyUlg4ZYriG
	 buRvTKH5rmMHHBAL3I1JCySJCcEWS79sFCjH13CQFodd/T7PaBWcuAyVCZ+gDwCxAm6TN
	 4/D6ltGpejp1U0NNwoNpYqDCJJLcBzzmdYf0f1gS+gSrC12EGgX+3WXWOTOx8K8kdch5M
	 48QrTmGyXPFMczs1qOw+2Giq2Hz/Ur5F6IoR+MwFTw/i8Vy6QJs0ecptThV5eLePfi4ns
	 GcswlfQusLaSiDNiY+zDsdaA3U+k35assnbIG95U7zc/qF+76s76zSOWXhxi3PUAcpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=MPsgQZb2CwjXLnghvprBXTFhb8bIoaGTKjSHpd51qec=;
	b=pmmSE7DglyaOhhe2kGW84F+58SDx7XSvEaKWwxp9vAAjvRb4l6t4ekRXjxh7Qk29pDzf
	 fe32QhNojKUviN9Rkjse8ZNnVGduYBdDC2p9NdBJu9tKvFxJoAHQiW8T9dPCbUjeIEXnq
	 pnDdgoyY43iu7HYUJZ3E6byeIg6ZuLnNXXIHNVaPk/z7/zaZJ/z5d74PInaD+xAOKnyAv
	 fhS4iHxzSzHhQEYfLzdIaSd/yf7T4TuHI28O+WcNOI5RAKzXOwQA2BQkxq48CFs0SQQwa
	 9Ip1FeTbcGnCFxg8cPBy0GCrLLZD3PO4EGTTykUZhuwFIREnFKavt2eXBx18+k++XsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oh5+9dTl;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92356606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 20:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92356606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oh5+9dTl
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so593823c88.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 12:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798574745; x=1799179545; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MPsgQZb2CwjXLnghvprBXTFhb8bIoaGTKjSHpd51qec=;
        b=oh5+9dTli7id1QIDfQInOcs/o8W5tiUMRhHAIL6NeSIvBTDxo+UrkyFTraAX1SZmBQ
         CQt1D81DUjcSsj63Gnu749rlK3Q2BIw2FlAzkUIdVWc5bhjYJPvtkAXfMBPSdNOo8CJt
         Zb4Upv4Bf4L1jMcP/NOLnrEVXMPTR0TgYWu9sAZNjZD0jJ963EOTGarh1uD2yW/3DLyx
         rZDRd1I1Ijy2YMdUIo99mnngNO4FK/sIB9SwMgeeAsx5vsqdDTIEh13SjUKqHbX2Z08E
         Qi0YP9Ip5DSYNDmZKAhOfMDXMQvmrwHflnV0P3rzTpVbRJSVwW4Jr9WHu+iEYQqM0AO1
         pF7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574745; x=1799179545;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MPsgQZb2CwjXLnghvprBXTFhb8bIoaGTKjSHpd51qec=;
        b=eNARWEXcpq2d37sS82gCAu2JGjbBzLyok9iUmWNWk3jNp/CHViHfxTxjdyhxJaHOsB
         ovnHsv0eecMpmLW6tnYW1urDxPvKnMHHsq6owNRySk42HMyz5alDDapTgXnFuf/iP4ua
         JesAR7z7NsyQWo24ZgYxNxwA9iG8ZNKWyXiyUus0nRlm1xInnVHeTPWgs7fGP9bXFaHO
         J2vVknoVOvpRcPf1M79ba2fGyKBmbv/pphHd/TchLMrgf4HsbWqs2XlkBSE69TBVFYuU
         SpmZR5eo7QQE6AHsYWhYuew1nh356znjmf2Y4jAO60tltdCGs1KlB1hYa2wQG15Ug4IR
         OWUg==
X-Gm-Message-State: AB4q+uH8SN8yn2+//noMCo+CjUacTaRC/+QGIY6imlMD7GkzEEa9+Dxq
	IwKfYd67fkWHDAK9TRB2LEIA5gyZxjzGItkZ9pGtd4DEY9iZsxLPKgK95NDQKg==
X-Gm-Gg: AZFdTZcBzwxotCpAFRRd2HaSCMTNYhWou4W8W5JVuMR14iX0uZ9ast/rsUL+03Qv/qA
	+MKPpI72PNBULzRk71UKhMDBW8W4AI0QB7Tzjs81sKU6E3EtPhTqw6kJyDjTHKrUpn6VuV8z6DH
	0eDNia/3UGhiGHWk7Em2JZS7HICPr0sGXVhlxRhmheR5fCLdnIGVtBdUW/S8PSmzKxAuxd5+hNO
	ZmFBG15TVieUS4IQPWvEfV6pwL7BTptVvgSG285G4gBYRpete8951XBRKOALgBdIopNp8MFUPE/
	KCRXm3ihSYz8xzU1A5Pi62+iGR1x4o06YJEAtYybFqCqHipQ97I2pEq33c1dPblaovHvThjDAjr
	eNaH8VDs4Kq4DJhFWmu+OxhwT3Rj4kFD5YV1mbynzzMAc8iXow1GoOQSahPLbi52BokbY4w6Yb1
	8c+64ayunNqX3gZfigWs98x7eHtqaUq2t7emGiUl0+EmETt5Q741qDH/MMaQgTLHnXRgkDm8NxO
	woDemRDEIWS1IPYE8qeAviOWlRyxLZ6JrV3o8jfARdfzcWGihehWTJJxRMTx0wWpOOv6EoilXOs
	3/qHKtw9
X-Received: by 2002:a05:7022:29c:10b0:1c6:e24e:5efd with SMTP id a92af1059eb24-1c9b7db269amr24302217c88.13.1798574744546;
        Tue, 29 Dec 2026 12:05:44 -0800 (PST)
Received: from [172.17.0.2] ([74.159.23.205])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm92744500c88.7.2026.12.29.12.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:05:44 -0800 (PST)
Message-ID: <6b341298.cf098c9d.32c94f.d2b7@mx.google.com>
Date: Tue, 29 Dec 2026 12:05:44 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8267403854580057779=="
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
To: linux-bluetooth@vger.kernel.org, merlijn.sebrechts@gmail.com
Subject: RE: [BlueZ,v2] policy: Fix A2DP staying down when HFP reconnects
In-Reply-To: <20261229140453.15657-1-merlijn.sebrechts@gmail.com>
References: <20261229140453.15657-1-merlijn.sebrechts@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8267403854580057779==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1256216/

---Test result---

Test Summary:
CheckPatch                    PASS      0.40 seconds
GitLint                       PASS      0.27 seconds
BuildEll                      PASS      20.14 seconds
BluezMake                     PASS      298.27 seconds
CheckSmatch                   PASS      306.82 seconds
bluezmakeextell               PASS      97.66 seconds
TestFunctional                PASS      1795.29 seconds
IncrementalBuild              PASS      300.31 seconds
ScanBuild                     PASS      1107.97 seconds



https://github.com/bluez/bluez/pull/3114

---
Regards,
Linux Bluetooth


--===============8267403854580057779==--
