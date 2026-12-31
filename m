Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798685513;
	b=xTeMdAVWQObe0MpdvrQjs6ROurAqorrt8YvFaPN9OxZnP+OgSrbd/kLiP2nCQyERL7cn
	 ydPLsGX7pQzk5IpX3eAKBf/P91olULOtW1wpefY5qdUCrGhh7R9nduTyhTFf47a4WtzyB
	 G8dlm0sF7A+39QUXTEMFqXvYgG/U4Ihra4MEvSjykcRvFSEdSQ1IwTbfWHmrbz8M30oFR
	 bz2PVnZF1MbQ+dqBozbbLvjp9Lpiv2FMsRjfZZxC/YGdo4HgjQOhM9r2s1dpBCo6s0vUE
	 CDmTdXQJfO0YT/pfGp+0GwYr37HYc9VmB8GsmA1E2HZK+iJ4LOVFUFY2zKiTTyd36XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798685513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=p5bFjasTs7ly8HhJG1oQBXCwWnIYygZtYBg0GD7dG+4=;
	b=Yariwm/cRx/ZRElCTTWglWSOKh1wbzPa9g1yd46Plx/9FLQjXHnSpzbmnAHzXHNaaDox
	 /SO4tbeckHSTQUYZcYpecc+kwDARHKrx6pR00TI8uyLsPBKtzYGZkPJKEhym+sNfJhgZC
	 f163RuZPuIvnXcAd35m6ir+j6h/NZiRQUhYGkIZPF/+kFNDSjb2TRxebnl36lFhfsrCPK
	 wj087FhRv/CQNAnUFMIFT95JwR9OKdaFKDyRkFRBpSv4BTAXPvfAPbY/Eq9d/UYoIO931
	 8ULTbQMj7Lmc6djxgYtU2dW7GEMEaR9cQnZvb3MtF7UX2EXZxQrK17nsshMZVORrnAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T3f/o+LH";
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0945E606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 02:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0945E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3f/o+LH
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-7401ba7613aso2089323eaf.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 18:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798685512; x=1799290312; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p5bFjasTs7ly8HhJG1oQBXCwWnIYygZtYBg0GD7dG+4=;
        b=T3f/o+LHtZ8cMctWuGLrn3RS8kNX19NuvnmaDCLAOtZGOokX8q/UKmbkZ9pRXiHS0J
         ORwmMMhbCmGymTtWPNG+uLfaRHg9UdACwEyAdRNka+Za3x3JAheBGnyQ/3IT8R0e+g9Y
         fDpUk9rpEZGkC4p901vdJcCyGTk5lqYkVh4l5+3CyCZEGfum2JBepp8ZbfS9+e3Vv4ZQ
         HEEOFDq1kuxniVzpUNBygbuqfjJPChpH25f7dCMcGhtzyYZ6HqBq2JnfOWp2wmIi15S8
         Dp3IFtsfflL2y/BfWqqhRjes6K0OqHxjuXnuXHqkXmdlGelwGxWWwyU9eRz8fnN6qtbS
         UP/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798685512; x=1799290312;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p5bFjasTs7ly8HhJG1oQBXCwWnIYygZtYBg0GD7dG+4=;
        b=QlNbZ5Srh3vC4iAPUuXwNzyeOmlxbvRVOfP97tkjqhy1tiShuUAUpNh3iQrioiRnrd
         yXUTA6dqKfz/zY43pOnb0or1VoI01/1wm65xzt7rTmOQ5UvyrZtODXZCDrbHM8dfrEX6
         kEOIhz7YpJsChK4ztJoSsDWvP8fk/eqhkLijcUmzG3wfjV2pa0ySVZIGVJayKlnmSI+E
         9yD5530Wt3KPMygrQ3olcx6+DJyKutC18z7eLhQCaEgs6wUEfRpzG53IMAkJDG7D6sgs
         YgH6cdkSDM2YxLVzUqT3aGUU2gfyOVyIEBlMyS0BchcG+v0ycAhEYLYLExQDGQJz+tHI
         NMng==
X-Gm-Message-State: AB4q+uGJex8ZgFOqhqE0UqVWXQ0IHWNxHJieAJiB+RF4YmQdBK9ZFyGF
	FCOJm3gv898/kehNZt1DSSvXOVpsfVGWkbxInP0+yZ2s9sNaLyHXRilzsfNbLvjb
X-Gm-Gg: AZFdTZc78Gqza1xCkbT4yXcHdkxL0l+zoeglnW1H+vTVP1GNT32tq58oCCic+UPHJnf
	d0xOgTMptq8Kedlz9/pc6orJqM5992kFwdnG3GRM7GVuiHj6FS6XD9ndxKqFQwYqvY+FlABYt1S
	PxUKBffKyK6jp5W1Vn2MW+QJM46mXGk4lp4ICDFRszdXCkV9WTfVcVrDqdhxAJda+IT5NR6QB2+
	lp57lCI+Huma7XuYK3IK64QHf9IzonPFxs3D9OCWBExLE6upvCYdJlm7Lt+u0YJam4cxCclh9P+
	3PGNKFkrXVRik22eHb8s7uigRZdUdpXI8g8sImBn/0Uz8Ag5inz7STczSMiAMiVW3dKFBjl+Eqx
	K/dt7YRUdVfyXHeraWH7EwE4nMGJxhYExpSUAKdGKIaHbUZHnAj7U7yB0w6lY88vWyfUDfg5miU
	oIeg66M3tDJyucuCZK2KHKYOnrhu6ubMDRtqVUuEQMCaNNLDHHJTHhKUbiGbjp4TgD2l9nalKBd
	Jn9aPK7rzfXlJBEKBy8KKhwn+Hzeg3kGcjK2SymoAYR5WmU4Az8hhR7hD4qt9L51Tph3eB3Zevz
	wGaj9g33ig==
X-Received: by 2002:a05:6820:206:b0:71b:87ac:6eda with SMTP id 006d021491bc7-73ac80796camr18446627eaf.73.1798685511867;
        Wed, 30 Dec 2026 18:51:51 -0800 (PST)
Received: from [172.17.0.2] ([20.102.216.202])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm12878316fac.1.2026.12.30.18.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:51:51 -0800 (PST)
Message-ID: <6b35c347.199aacf7.fa991.ebbb@mx.google.com>
Date: Wed, 30 Dec 2026 18:51:51 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0467536373604758411=="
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
Subject: RE: Use Write Long for long values in bt_gatt_client_write_value
In-Reply-To: <20261230235648.13741-2-jgallegohijo@gmail.com>
References: <20261230235648.13741-2-jgallegohijo@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0467536373604758411==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257442/

---Test result---

Test Summary:
CheckPatch                    PASS      2.76 seconds
GitLint                       PASS      1.76 seconds
BuildEll                      PASS      20.61 seconds
BluezMake                     PASS      319.57 seconds
MakeCheck                     PASS      14.87 seconds
MakeDistcheck                 PASS      152.59 seconds
CheckValgrind                 PASS      368.66 seconds
CheckSmatch                   PASS      326.82 seconds
bluezmakeextell               PASS      105.73 seconds
TestFunctional                PASS      1905.62 seconds
IncrementalBuild              PASS      394.12 seconds
ScanBuild                     PASS      1222.64 seconds



https://github.com/bluez/bluez/pull/3119

---
Regards,
Linux Bluetooth


--===============0467536373604758411==--
