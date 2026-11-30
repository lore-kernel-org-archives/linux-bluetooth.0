Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009175;
	b=B4ebom86yXqIVXfJ8esFdskPsOcV2aDH7UH4KA4j59MqK/5pIT4dO4fJKEw6ayyIu8Cq
	 THDi1AWcFUefU2Rqk4Ys35xfoT26wYeQXCrhNHn5c5hhq7F2qCM/DMQ47YdF2sRS5N997
	 ks2shclYMOdFt0eEFjcajOTLmQ3WWeIWyAP88Ioc/SBj+3d37+x7+E+DtmI4van+vIfDZ
	 p+OaAtO5d/hFIs14jSVPMMRTbR70zKG0o5eRZ0WOwYmc9QFJaHS5M2bYBoNC1nGpAqY6Z
	 +S9X5ay+gIgncyS9Rs1PO9riDUxftiJHUYZ3Pco2yr2DSURnXwT5ROJytD5JBka4nzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1EzjSRhkqZmD792a/JryL2FUwDstHJ+iFZg9MAcqPsY=;
	b=WOFcQCmN6/d5GEg1UWm3Hk6sQpmfTzLuoOUt0WS9OrGhk9UT2AUkErvgFnUgnQbO2Yxj
	 HgiW6riNZP1ZICyU2NNvRHZfBy+CUbmfvvTB2faaIIBEmJpJq+UmsVGnNW4RwPUWkvCS4
	 CCTYJqAaje3rOGfOm+RG6qIqnGoMG+5Tw2KMPM73kdkrZ2iK/1N4JwFshnLorRiCCiPmK
	 Bfesjs0sv9Kto86+pUfMLcQYW+Q/fCR7OdLsYS80lfK0Q7VKw905CWqWI/np7kdIp8AJZ
	 Ho7i9NrV01tjAG0IuvmZsOKYW/nJql+HUmq12R1AUtfwwTYNKFSati/yt/6YsdW65uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=archive.org;
	spf=pass smtp.mailfrom=archive.org;
	dkim=pass header.d=archive.org header.i=@archive.org header.a=rsa-sha256 header.s=google header.b=ejrVgToI;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CC1606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 03:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48CC1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=archive.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=archive.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=archive.org header.i=@archive.org header.a=rsa-sha256 header.s=google header.b=ejrVgToI
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-380c28f9e35so10911034eec.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 19:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=archive.org; s=google; t=1796009174; x=1796613974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1EzjSRhkqZmD792a/JryL2FUwDstHJ+iFZg9MAcqPsY=;
        b=ejrVgToIPiSd+fgHl+N5z2j1/KCdl5olyc/l4RCdrG9vvojteP+8jWpd6ZK+Pl42JQ
         PWjtYF3Ry02F3LTyL9byCKNF03VN2Byyhy9JTsmd5XvRnEZbw+tKFND0ukMjPtgulxxP
         Ni1EuI0aIDooNnMIYdy2FQuP/E72u0dJCmhYdikbqoXxTfY6C7wKG/3xK/+evnoEDYJs
         wap8ZQi2I+XJGNZGvvRofiWTg4n1jOKxufUCPQlwLV3dIYL/DHsgisq412KfXsfZ7q2l
         SPWCV3T1Tutc43PBF89IeZJW7B28O4pmPc1XtAj0zQId8Y6feiu90Szy0h2eW9S6lcyv
         yG6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009174; x=1796613974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1EzjSRhkqZmD792a/JryL2FUwDstHJ+iFZg9MAcqPsY=;
        b=E9q8xXPRzyNBZH7fhwinn1+EyC9Iam+PG90Iyns42lCjmJvS0IHHi0Qp7Yu1h54DEY
         NvIsvddu83OlF3xBe7qfi/T3gKfIVcab3zpI18hqOYI+Bx8kmn0jjFG0xkzkKQSKjbvH
         aJkspm5+cp/DwBOQr6UNQkUozxysVLRMDEXzNUK7hA9qzkjeY5o73OIpqmYnyFLj5VG1
         vc9YiE5zVQfDu62vn2L1eBPgeZczwTNQYofH64fp1Sar7zPYOvHibswWevZ6JsXyWMLJ
         L0iSj6G6agFWp84RudguWJHzYXI7fyeDdbOhVOKEi/ytgU22jsseBOP0lVTGWECyOGJ0
         X7SA==
X-Forwarded-Encrypted: i=1; AL+hErFbresJFC+aozYDLKHExV3EqdP6257FGQrwwmHdf3B0h2jYcQN4jjM/svYepHTN68TIIcPsAUL2Qj1qicPv91A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EvYOWQGahgnuLIZLib/eMPstHMOGfVWM1aj1bWFATYpJBVFrI
	+B+apD4NgDrsOGTDI22T1C6zOvr17Ispq69cRfzBKH2t5apTjxsCX8EAA4ZdD22H9BI=
X-Gm-Gg: AZFdTZepzoF53upIFQvnxjoK1nuRY7PWSUrNNoeTrt3zULEtZY8fpSX/5Rae1fqrWaI
	HATtSaUK26IhVDIec+WBl8mnqDnaRPSVNB6lTieWzdwt96f78W7yWrGjsUwD7Jb5bScK1Elw6JT
	qynLNm90ro2znrwH2jenNqEm//Tn7KKMnm3ux72GGZ0wJPyapGlNQsHA8zdYNCluHoUOU1y11Ka
	UR6hGkSS3w+bEz3r8JiH5mLqYVoLD3pD4tpRTCordn8mBah0GrQR7ZMcANO0LlYQT3n6iXqlzuE
	yDHGuIQTRAnzMY3veVmhOS789T00KnfVUYt0trIpORqQn+qO/5bEGb6k16zulHcZLClIoJDQc6O
	u7A5A/aSm8Z6V8EDHvkyagdqf0xnmI7X0qv0By8FTxK5tUSWEJujk48otx+dBNHXnNouFldpyz4
	/0EoPznNEx79aqFyicu8q7/lKBlVDifBkNQ+erkggoSd9vy+6GPDYBsQEiv7mHb7VrkKw0dH95F
	9ApW2xqxhf22rT1N1POtflHL9Fyzd6Yuc0CAZsNCwmEnMcGEjaotw6fdR7vNQwKaBoNhuoC72/s
	zDF7bh5G4TD8b5R2CAsBYbBK
X-Received: by 2002:a05:7022:4181:b0:14a:a6dc:9cbf with SMTP id a92af1059eb24-1b5568abf0bmr43579250c88.4.1796009174316;
        Sun, 29 Nov 2026 19:26:14 -0800 (PST)
Received: from omarchy ([98.47.114.6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm66048806c88.11.2026.11.29.19.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:26:13 -0800 (PST)
From: Raymond Berger <ray.berger@archive.org>
To: dev@deq.rocks
Cc: Sven Peter <sven@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] Bluetooth: hci_bcm4377: keep ASPM off only while the firmware boots
Date: Sun, 29 Nov 2026 19:25:06 -0800
Message-ID: <20261130032506.27039-1-ray.berger@archive.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127132501.262651-4-dev@deq.rocks>
References: <20261127132501.262651-1-dev@deq.rocks> <20261127132501.262651-4-dev@deq.rocks>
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

On Fri, Nov 27, 2026 at 02:25:01PM +0100, Andre Eikmeyer wrote:
>  static void bcm4377_disable_aspm(struct bcm4377_data *bcm4377)
>  {
[...]
> +	pcie_capability_read_word(bcm4377->pdev, PCI_EXP_LNKCTL,
> +				  &bcm4377->link_ctl);
>  	pcie_capability_clear_word(bcm4377->pdev, PCI_EXP_LNKCTL,
>  				   PCI_EXP_LNKCTL_ASPMC);
>  }
[...]
> @@ -2425,6 +2436,9 @@ static int bcm4377_probe(struct pci_dev *pdev, const struct pci_device_id *id)
>  	if (ret)
>  		return ret;
>
> +	if (bcm4377->hw->disable_aspm)
> +		bcm4377_restore_aspm(bcm4377);
> +

I think ASPM can end up off for good when a probe fails between these
two. Any error return between bcm4377_disable_aspm() and
bcm4377_restore_aspm() (enabling the device, BAR mapping, OTP read,
IRQ setup, firmware boot, RTI setup) leaves ASPM cleared in LNKCTL.
The next probe, after a rebind or a reload, saves that cleared value
and later "restores" it, so ASPM stays off until reboot. Restoring the
saved value on the error paths, for example with a devm action
registered right after bcm4377_disable_aspm(), would avoid that. I
haven't written or tested such a change.

Failed probes do happen on this MacBookAir9,1. With all three patches,
Bluetooth hung during setup on most boots, and on the rebinds that
followed, probes often failed with -110 (firmware boot timeout) before
one succeeded. On those boots lspci showed ASPM disabled on the
Bluetooth function afterwards; after a clean probe it shows L1
enabled. The timeouts themselves came from outside this series:
brcmfmac's probe reset the whole chip while hci_bcm4377 was still
starting, because my distribution loads hci_bcm4377 first. Loading it
after Wi-Fi is up fixed that (50 of 50 clean boots, 10 of them with
all three patches).

ASPM on the Bluetooth function is what moves the package C-state here.
Idle, with its ASPM bits cleared by hand (setpci) and then restored to
what 3/3 leaves, each pair measured back to back in one boot:

  AC, screen on:       PC3 28%, 2.49 W  ->  PC6 22%, 1.97 W  (package)
  AC, screen off:      PC3 55%, 1.51 W  ->  PC6 54%, 0.90 W  (package)
  battery, screen off: PC3 54%, 1.45 W  ->  PC6 53%, 0.93 W  (package)
                       3.35 W  ->  2.67 W  (whole system, discharge)

Your commit message says this model reaches PC8; here it stops at PC6
(PC7 to PC10 stayed at 0 where I logged them). Did your PC8 run
include other changes?

With ASPM actually on (after a clean probe; in my earlier runs failed
probes had left it off), resumes with all three patches were fine
apart from the rtcwake one in my 2/3 reply: 7 of 7 with Bluetooth
unbound around suspend from userspace (ASPM on again after each), and
8 of 8 that went through the re-probe from 2/3, alternating ASPM on
and off before suspend. That's too few to rule ASPM out, but it
doesn't seem to trigger that failure by itself.

Tested-by: Raymond Berger <ray.berger@archive.org>

I used Claude Opus 5.5 to help run these tests. It spotted this issue
while going through the code.
