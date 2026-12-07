Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667342;
	b=K2aQ0fwitUtPL51bqT5gP4RHYiRf2FcXQETY426coFLJZNUD+liz67fVSndl1uX5fmJT
	 DevIkYAPBuvniba3hAReKZEAiEwMq/2z08eQ2KAoH82l7ZD9PZdalFqXeAaBBpJd5mHgj
	 Lx+/vO4mg2GqhnMm+UzbvlZbn1Pkc0HhOg5mH+TDdYRsr8Y+pp5cjWlpvdvWhqHHftDOR
	 TSj3Qh4fKUwETxua8yh0qkh6Z3jYEPL3hy7KgRNzc2Wc/YB3nKkAoyaCkrfCVdXirHAcJ
	 1EV/Dv/8tIZmcq0ar9OQopATG2XMj8eJ3cWyhxUJ6/MZzu2T1mGA4RhOdY+msIdf4VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oXHB6SXxxW5vwDV2TvmJxFMUc2a1yd2SGEHM2Mi1h7E=;
	b=NwVcGNdi+BH0+7YslMaeuG1BzneyCdUSg1uttboiTkRmYZgSHDbmjjO1vFuZUWJbmIg2
	 U2O/iOvPwizf7EMg/0EVcpIqQUdTgALFekJdgFbo4uIiFkfOmnHueT6DxP43WGyL6NMRQ
	 JoSkfXRuqKA5CVoUHeQgwxWmyklmqFGD0PbmvV9eKnxE9fW6LWcoem+siMpcgTGplDs7l
	 vBkgoPW+hYGh5iD3AFJj26Kd7zLM///daHrkNT9785c/RwqVKSthi2YWquy8gVqxsV+4m
	 Da891ycXKDDqsakPVxpJExy/aTHSSS17QuUKB19cXdPOpmH2b8Db+ofyFiAMSmihaPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mIF+/MMH";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F8A606A333
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 18:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F8A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIF+/MMH
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6030782c88.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 10:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667341; x=1797272141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXHB6SXxxW5vwDV2TvmJxFMUc2a1yd2SGEHM2Mi1h7E=;
        b=mIF+/MMHD4Ea5xjrfR+l2M+l4JTIY23KWVhXsQwQwrQWjSEpyGmX+gR+Ftkjcy41NK
         sf7/FvmtYMUiELtnF1v7GSzUIadgsWNXVUybzZ05ocEfcZNGaJIRCHCHQ9AvbE3rO5t3
         X1aH07XcLuJoN8+6FVvYhuF+jPAl4fcmMOmtmbxQftY0lYprHuKI+4e8BO16mgzvrcja
         Pwg+JW642TCRdh+swNTMidGQslA4cD+Zp9kBNgQRz9SH57WU0y+zELkFhXM/lWA0Bjya
         sFxi6FiIGsMEezybtF6DhQ4M6a97+GmjvGzeKop6bKV/M3dgPRMZs5QnxveTdY36AvDz
         85Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667341; x=1797272141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oXHB6SXxxW5vwDV2TvmJxFMUc2a1yd2SGEHM2Mi1h7E=;
        b=XdCmVtZUuxVLZaGyQ3pttosNO65eStNvh5K8HAfA8w2gTt53FRIoUeIUrQq7BcNXii
         hCi9DwyfwfiLz85/6+e05v1nz4yDP65vPsvfcnRWzsWmCbIL9t4IoL0Y7B6Ug6+zwUoa
         sj0UZpWqMheBiHDTeeOJ5sdsMKz4R6lrqJrE0vdPe71niEJRII5/KVQ1JflEm12eddC6
         gy0Xb8OjuYFfMET0ABigP80RASOtojORvwP6fqR/EpyN7gv1lJ4jTbiDUvvv9pUJZXcY
         YbT3zber5oRf2EruxycVJf4M+8HsugMD3TF6dFMX+x7wK2JkmXnzFNLLXsryJfLR3Y9S
         T3aA==
X-Forwarded-Encrypted: i=1; AL+hErFtnTb3gkQtzm5TMOn9DXJeMMNDPxqGbDc9bXqL/AKlnOQq5W1bHeSqdWh3SrcUltzyWcdUKKrP1QibgpV/1gU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0AB8qLzSMF+erRtUP7cYVwFPY0a60p3k/zUUpDA59t5kgUQJM
	QFN2u/BSTVUijEqykwMyUYHGBf1kWMiIUOVJDeIbMkGy2m0uAUafK9U/
X-Gm-Gg: AZFdTZd2WIXfw9GjK8vSZC4l9XiuHGNKC7Mj6BpEzuUOYJN5RRK24k2/yKuTpjEsY5L
	OPIQy0G75elED2pqRCtpqBV5oIrNSXaMSLCE5Huan1D/dYuHC8IWLhwc7c+rEJx5MXlQ85LT7Yu
	BCyGiNiHdQ9CpnmGhhehKCjjd6sval9W6jCnB+WkiNIygvel0fuXlGy4VBEV1jvnCWCoGUAYuZ+
	kg2y5pe3TDLKatrgzJQckCvJjEYQH6oEPfp7fiTFQgLTJDCJop0vNs3LTS2KXYBlNeVHgrx7WHC
	/J9mRhtPsCHYNnKVl++0g7kHRhKiXyJhDIFnKynHzbSb/fiw2G8oT/AezR31zZos3v38HhkHl2T
	rnS33M+Hm3WigXAotJpV9VzKmWxiu0BULaAPvJFwrNIvPW1Qv7eYQQd8wS/Xj9xNslt0Pf/VMS7
	NzcUvr9BtPA4bJGx6EQE7C5pOXRMWxoyjRcmRMUIRxr/QnqHykIfFmtpLbOvLuVb0s7NgnN7+jz
	k5ao1SmPWqcptkmLBWeFlLncbAwu9/uXAQ2N/BBfJED3w1Es3dgFo79aMwd35tcxQ0/GmmDsDGl
	fMkAy/jH2VcJ8pQD3baatEz5R0z59MHU/VrgfA/wRnFCijjNkHeeYVVAYCKsUDTkaBo=
X-Received: by 2002:a05:701b:281c:b0:1b5:1a41:f3b6 with SMTP id a92af1059eb24-1b5d70647c7mr9785279c88.4.1796667340621;
        Mon, 07 Dec 2026 10:15:40 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm35471925c88.15.2026.12.07.10.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:15:39 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Hans de Goede <hansg@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	linux-usb <linux-usb@vger.kernel.org>
Subject: Re: [RFC PATCH] Bluetooth: btusb: Try the device lock when the CSR quirk re-enables autosuspend
Date: Mon,  7 Dec 2026 10:14:57 -0800
Message-Id: <20261207181457.3668122-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <3a36f24f-c7a4-4b9e-b35d-7f046ddf4717@kernel.org>
References: <20261204185010.1687331-1-praneethb2002@gmail.com> <3a36f24f-c7a4-4b9e-b35d-7f046ddf4717@kernel.org>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 12:17:58PM +0100, Hans de Goede wrote:
> usb_enable_autosuspend() is just a wrapper for pm_runtime_allow(&data->udev->dev);
> something which the btusb_setup_csr() function already does a few lines
> up without locking and you are not fixing the locking there.
[...]
> Arguably the whole comment on usb_enable_autosuspend() needing to lock
> the device is bogus and should be removed.

You are right. pm_runtime_allow() does its own locking, so the comment
asks for a lock the code does not need, and the patch fixes nothing.
Checking the code behind the comment was my job, not yours. Sorry for
the time it cost you. Please drop this RFC.

The btusb series "Use a PM reference during QCA memory dumps" relies on
the same comment, so I am withdrawing it as well.
